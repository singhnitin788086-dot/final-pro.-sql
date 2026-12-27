-- ============================================================
--   FINAL PROJECT : University Course Management System
--   Database      : MySQL
-- ============================================================

DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;

-- ============================================================
--  STEP 1 : CREATE TABLES
-- ============================================================

CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Students (
    StudentID      INT PRIMARY KEY AUTO_INCREMENT,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    Email          VARCHAR(100) NOT NULL,
    BirthDate      DATE,
    EnrollmentDate DATE
) ENGINE=InnoDB;

CREATE TABLE Courses (
    CourseID     INT PRIMARY KEY AUTO_INCREMENT,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits      INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
) ENGINE=InnoDB;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName    VARCHAR(50)  NOT NULL,
    LastName     VARCHAR(50)  NOT NULL,
    Email        VARCHAR(100) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
) ENGINE=InnoDB;

CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY AUTO_INCREMENT,
    StudentID      INT,
    CourseID       INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
) ENGINE=InnoDB;


-- ============================================================
--  STEP 2 : INSERT SAMPLE DATA
-- ============================================================

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics');

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
    (1, 'John', 'Doe',   'john.doe@email.com',   '2000-01-15', '2022-08-01'),
    (2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
    (101, 'Introduction to SQL', 1, 3),
    (102, 'Data Structures',     2, 4);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID) VALUES
    (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
    (2, 'Bob',   'Lee',     'bob.lee@univ.com',       2);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
    (1, 1, 101, '2022-08-01'),
    (2, 2, 102, '2021-08-01');


-- ============================================================
--  STEP 3 : CRUD OPERATIONS
-- ============================================================

-- READ : sabhi tables ka data dekhna
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

-- UPDATE : student ki email change karna
UPDATE Students
SET    Email = 'john.new@email.com'
WHERE  StudentID = 1;

-- UPDATE : course ke credits change karna
UPDATE Courses
SET    Credits = 5
WHERE  CourseID = 101;

-- DELETE : ek student delete karna
DELETE FROM Students
WHERE  StudentID = 2;

-- DELETE : ek enrollment delete karna
DELETE FROM Enrollments
WHERE  EnrollmentID = 1;


-- ============================================================
--  STEP 4 : QUERIES  Q2 to Q8
-- ============================================================

-- Q2 : Students jo 2022 ke baad enrolled hue
SELECT *
FROM   Students
WHERE  EnrollmentDate > '2022-12-31';

-- Q3 : Mathematics ke courses (max 5)
SELECT *
FROM   Courses
WHERE  DepartmentID = (
    SELECT DepartmentID
    FROM   Departments
    WHERE  DepartmentName = 'Mathematics'
)
LIMIT 5;

-- Q4 : Har course mein kitne students hain (sirf jo 1 se zyada ho)
SELECT   CourseID,
         COUNT(StudentID) AS TotalStudents
FROM     Enrollments
GROUP BY CourseID
HAVING   COUNT(StudentID) > 1;

-- Q5 : Students jo DONO courses mein enrolled hain
SELECT StudentID FROM Enrollments WHERE CourseID = 101
INTERSECT
SELECT StudentID FROM Enrollments WHERE CourseID = 102;

-- Q6 : Students jo KISI EK course mein enrolled hain
SELECT StudentID FROM Enrollments WHERE CourseID = 101
UNION
SELECT StudentID FROM Enrollments WHERE CourseID = 102;

-- Q7 : Sabhi courses ke credits ka average
SELECT AVG(Credits) AS AverageCredits
FROM   Courses;

-- Q8 : Computer Science mein kitne instructors hain
SELECT COUNT(*) AS TotalInstructors
FROM   Instructors
WHERE  DepartmentID = (
    SELECT DepartmentID
    FROM   Departments
    WHERE  DepartmentName = 'Computer Science'
);

-- ============================================================
--  END OF PROJECT
-- ============================================================
