-- Thay vì dùng =, ta dùng IN để so sánh với nhiều giá trị
SELECT *
FROM courses
WHERE price IN (
    SELECT price
    FROM courses
    WHERE instructor_id = 5
);
-- Subquery lấy ra tất cả giá của các khóa học do giảng viên Trần Văn A dạy.
-- Mệnh đề IN kiểm tra xem giá của mỗi khóa học trong hệ thống có nằm trong tập hợp giá đó không.
-- Dù ông A có 1 hay 100 khóa học với nhiều mức giá khác nhau, câu lệnh vẫn chạy đúng, không bị lỗi.