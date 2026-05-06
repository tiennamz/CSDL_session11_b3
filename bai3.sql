DELIMITER //
CREATE PROCEDURE calculate_money(
	INOUT total_money BIGINT,
    IN patient_face VARCHAR(100),
    OUT message VARCHAR(50)
    
)
    
BEGIN
	IF(total_money < 0	) 
		THEN SET message = 'Lỗi: Chi phí không hợp lệ';
		SET total_money = 0;
    ELSE 
		IF(patient_face = 'BHYT') 
			THEN SET total_money = total_money * 0.2;
			SET message = 'Đã tính toán xong';
        
        ELSEIF(patient_face = 'VIP') 
			THEN SET total_money = total_money * 0.9;
			SET message = 'Đã tính toán xong';
		ELSE 
			SET total_money = total_money;
            SET message = 'Đã tính toán xong';
        END IF;
    END IF;
END //

DELIMITER ;

SET @money = 100000;
CALL calculate_money(@money,'BHYT',@notification);
CALL calculate_money(@money,'VIP',@notification);
CALL calculate_money(@money,'THUONG',@notification);
SET @money = -100000;	
CALL calculate_money(@money,'BHYT',@notification);

SELECT @notification;
SELECT @money