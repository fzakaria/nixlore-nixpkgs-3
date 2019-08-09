From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Fri, 09 Aug 2019 12:13:26 +0000
Message-ID: <61671.c519895788@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-519895788
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error work test
```
slave1# [   12.453433] mysqld[798]: 2019-08-09 12:44:21 11 [ERROR] Slave SQL: Could not execute Write_rows_v1 event on table mysql.user; Duplicate entry 'localhost-root' for key 'PRIMARY', Error_code: 1062; handler error HA_ERR_FOUND_DUPP_KEY; the event's master log mysql-bin-1.000001, end_log_pos 26872, Gtid 0-1-39, Internal MariaDB error code: 1062
slave1# [   12.458072] mysqld[798]: 2019-08-09 12:44:21 11 [Warning] Slave: Duplicate entry 'localhost-root' for key 'PRIMARY' Error_code: 1062
slave1# [   12.460188] mysqld[798]: 2019-08-09 12:44:21 11 [ERROR] Error running query, slave SQL thread aborted. Fix the problem, and restart the slave SQL thread with "SLAVE START". We stopped at log 'mysql-bin-1.000001' position 26139
slave1# [   12.463237] mysqld[798]: 2019-08-09 12:44:21 11 [Note] Slave SQL thread exiting, replication stopped in log 'mysql-bin-1.000001' at position 26139
```
