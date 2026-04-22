CREATE DATABASE CourseDB;
USE CourseDB;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    price DECIMAL(10,2),
    instructor_id INT
);

INSERT INTO Courses (title, price, instructor_id) VALUES
('HTML cơ bản', 100, 1),
('CSS nâng cao', 150, 2),
('JavaScript', 200, 3),
('Python cơ bản', 300, 4),
('SQL cơ bản', 100, 5),
('SQL nâng cao', 200, 5),
('Database Design', 300, 5);
--  Sử dụng IN để xử lý subquery trả về nhiều dòng

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);