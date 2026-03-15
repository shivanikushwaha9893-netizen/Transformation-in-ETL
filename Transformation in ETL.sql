 -- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

--------------------------------------------------

-- Remove tables if already exist
DROP TABLE IF EXISTS people;
DROP TABLE IF EXISTS colors;

--------------------------------------------------

-- Q1 Data Transformation in ETL
SELECT 
'Data Transformation converts raw data into clean and structured format before loading into a database.' AS Answer;

--------------------------------------------------

-- Q2 Data Cleaning Activities
SELECT 'Removing duplicate records' AS Data_Cleaning
UNION
SELECT 'Handling missing values'
UNION
SELECT 'Correcting inconsistent data formats'
UNION
SELECT 'Removing invalid data';

--------------------------------------------------

-- Q3 Normalization vs Standardization
SELECT 
'Normalization scales data between 0 and 1 using (x-min)/(max-min)' AS Normalization,
'Standardization uses mean and standard deviation (x-mean)/std' AS Standardization;

--------------------------------------------------

-- Create table for next questions
CREATE TABLE people(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
gender VARCHAR(10)
);

INSERT INTO people VALUES
(1,'Aman',25,'M'),
(2,'Riya',NULL,'female'),
(3,'Rahul',30,'MALE'),
(4,'Neha',NULL,'F'),
(5,'Ankit',22,'male'),
(6,'Pooja',27,'f');

--------------------------------------------------

-- Q4 Handle missing Age values
UPDATE people p
JOIN (SELECT AVG(age) AS avg_age FROM people) a
SET p.age = a.avg_age
WHERE p.age IS NULL;

SELECT * FROM people;

--------------------------------------------------

-- Q5 Standardize Gender values
SELECT
name,
CASE
WHEN LOWER(gender) IN ('m','male') THEN 'Male'
WHEN LOWER(gender) IN ('f','female') THEN 'Female'
END AS Standardized_Gender
FROM people;

--------------------------------------------------

-- Create table for One-Hot Encoding
CREATE TABLE colors(
color VARCHAR(10)
);

INSERT INTO colors VALUES
('Red'),
('Blue'),
('Green');

--------------------------------------------------

-- Q6 One-Hot Encoding
SELECT
color,
CASE WHEN color='Red' THEN 1 ELSE 0 END AS Red,
CASE WHEN color='Blue' THEN 1 ELSE 0 END AS Blue,
CASE WHEN color='Green' THEN 1 ELSE 0 END AS Green
FROM colors;

--------------------------------------------------

-- Q7 Data Integration vs Data Mapping
SELECT
'Data Integration combines data from multiple sources into one dataset.' AS Data_Integration,
'Data Mapping defines how fields from one database correspond to another.' AS Data_Mapping;

--------------------------------------------------

-- Q8 Z-score vs Min-Max Scaling
SELECT
'Min-Max Scaling is sensitive to outliers because it uses minimum and maximum values.' AS MinMax_Scaling,
'Z-score Standardization is preferred when outliers exist because it uses mean and standard deviation.' AS Zscore_Standardization;