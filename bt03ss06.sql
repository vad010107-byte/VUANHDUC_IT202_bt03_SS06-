SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(status = 'CANCELLED') AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(status = 'CANCELLED') > 5;
--  1. I/O (Input / Output)
-- Input
-- Bảng: bookings
-- Cột:
-- user_id
-- status (ví dụ: CANCELLED, CONFIRMED, ...)
-- Output
-- Danh sách các user_id kèm:
-- total_bookings (tổng số đơn)
-- cancelled_bookings (số đơn bị hủy)

-- Chỉ giữ các user thỏa:

-- tổng đơn ≥ 10
-- đơn hủy > 5
-- ⚙ 2. Ý tưởng logic cốt lõi
-- Vấn đề:
-- COUNT(*) → đếm tất cả
-- Nhưng ta cần chỉ đếm những dòng có status = 'CANCELLED'