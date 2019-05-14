From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.mysqlReplication is broken
Date: Tue, 14 May 2019 23:16:14 +0000
Message-ID: <61523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61523
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Slave startup, Mysql complains about a duplicate key constraint violation:

```
slave2# [   13.251931] mysqld[846]: 2019-05-14 23:05:56 140244492064832 [Note] Server socket created on IP: '::'.
slave2# [   13.260624] mysqld[846]: 2019-05-14 23:05:56 140244492064832 [Note] Reading of all Master_info entries succeded
slave2# [   13.262856] mysqld[846]: 2019-05-14 23:05:56 140244492064832 [Note] Added new Master_info '' to hash table
slave2# [   13.264960] mysqld[846]: 2019-05-14 23:05:56 140244492064832 [Note] /nix/store/sy51jcpgk8fgk513nxjmy0vxl0ail0d2-mariadb-10.2.17/bin/mysqld: ready for connections.
slave2# [   13.269160] mysqld[846]: Version: '10.2.17-MariaDB-log'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
slave2# [   13.411732] mysqld[846]: 2019-05-14 23:05:57 140244448229120 [Note] Master connection name: ''  Master_info_file: 'master.info'  Relay_info_file: 'relay-log.info'
slave2# [   13.414258] mysqld[846]: 2019-05-14 23:05:57 140244448229120 [Warning] Neither --relay-log nor --relay-log-index were used; so replication may break when this MySQL server acts as a slave and has his hostname changed!! Please use '--log-basename=#' or '--relay-log=mysqld-relay-bin' to avoid this problem.
slave2# [   13.427978] mysqld[846]: 2019-05-14 23:05:57 140244448229120 [Note] 'CHANGE MASTER TO executed'. Previous state master_host='', master_port='3306', master_log_file='', master_log_pos='4'. New state master_host='master', master_port='3306', master_log_file='', master_log_pos='4'.
slave2# [   13.432384] mysqld[846]: 2019-05-14 23:05:57 140244447614720 [Note] Slave SQL thread initialized, starting replication in log 'FIRST' at position 0, relay log './mysqld-relay-bin.000001' position: 4
slave2# [   13.437031] mysqld[846]: 2019-05-14 23:05:57 140244447921920 [Note] Slave I/O thread: connected to master 'replicate@master:3306',replication started in log 'FIRST' at position 4
master# [   27.692186] mysqld[858]: 2019-05-14 23:05:56 139952866141952 [Note] Start binlog_dump to slave_server(3), pos(, 4)
slave2# [   13.577537] systemd[1]: Started MySQL Server.
slave2# [   13.578946] systemd[1]: Reached target Multi-User System.
slave2# [   13.580739] systemd[1]: Startup finished in 4.737s (kernel) + 8.839s (userspace) = 13.576s.
slave2# [   13.651483] mysqld[846]: 2019-05-14 23:05:57 140244447614720 [ERROR] Slave SQL: Error 'Duplicate entry '%-test-' for key 'PRIMARY'' on query. Default database: 'mysql'. Query: 'INSERT INTO db SELECT * FROM tmp_db WHERE @had_db_table=0;', Gtid 0-1-37, Internal MariaDB error code: 1062
slave2# [   13.655481] mysqld[846]: 2019-05-14 23:05:57 140244447614720 [Warning] Slave: Duplicate entry '%-test-' for key 'PRIMARY' Error_code: 1062
slave2# [   13.658481] mysqld[846]: 2019-05-14 23:05:57 140244447614720 [ERROR] Error running query, slave SQL thread aborted. Fix the problem, and restart the slave SQL thread with "SLAVE START". We stopped at log 'mysql-bin.000001' position 24919
slave2# [   13.661485] mysqld[846]: 2019-05-14 23:05:57 140244447614720 [Note] Slave SQL thread exiting, replication stopped in log 'mysql-bin.000001' at position 24919
slave2: running command: systemctl --no-pager show "mysql"
```


### Steps to reproduce

`nix-build -A nixosTests.mysqlReplication`
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysqlReplication.x86_64-linux/all

This broke somewhere at 2018-12-07.


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.12, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"a9c7679ace80602b15de3c2b30dd6ec838e6c254"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

cc maintainers @edolstra @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61523
