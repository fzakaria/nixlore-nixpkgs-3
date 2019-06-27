From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Thu, 27 Jun 2019 10:53:47 +0000
Message-ID: <63634.c506297751@nixpkgs.nixlore.dev>
In-Reply-To: <63634@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#issuecomment-506297751
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've had time to test this using the instructions you provided on discourse. My configuration is as minimal as can be:
```
services.moodle = {
  enable = true;
  initialPassword = "foobar";    
  virtualHost = {
    hostName = "moodle.example.org";
    enableSSL = false;
    adminAddr = "webmaster@example.org";
  };
};
```
This results in the following error:
```
Jun 27 12:50:14 hypnos systemd[1]: Starting moodle-init.service...
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: !!! <p>Error: Database connection failed</p>
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: <p>It is possible that the database is overloaded or otherwise not running properly.</p>
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: <p>The site administrator should also check that the database details have been correctly specified in config.php</p> !!!
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: !!! <p>Error: Database connection failed</p>
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: <p>It is possible that the database is overloaded or otherwise not running properly.</p>
Jun 27 12:50:14 hypnos ainriknxqms310gm3k19d7bzca3vznj4-unit-script-moodle-init-start[21008]: <p>The site administrator should also check that the database details have been correctly specified in config.php</p> !!!
Jun 27 12:50:14 hypnos systemd[1]: moodle-init.service: Main process exited, code=exited, status=1/FAILURE
Jun 27 12:50:14 hypnos systemd[1]: moodle-init.service: Failed with result 'exit-code'.
Jun 27 12:50:14 hypnos systemd[1]: Failed to start moodle-init.service.

● mysql.service - MySQL Server
   Loaded: loaded (/nix/store/0d5ni4q3w0mbkx0dq3r3szqzxzrqch29-unit-mysql.service/mysql.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-06-27 12:50:14 CEST; 628ms ago
  Process: 20967 ExecStartPre=/nix/store/4yvyv354mckk037gx1dgpmydy3pw56b3-unit-script-mysql-pre-start (code=exited, status=0/SUCCESS)
  Process: 20971 ExecStart=/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/bin/mysqld --defaults-file=/etc/my.cnf --user=mysql --datadir=/var/lib/mysql --basedir=/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15 $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION (code=exited, status=0/SUCCESS)
  Process: 21003 ExecStartPost=/nix/store/gfcwg0a59mz1pmd0ly32ml7ggadaqyqk-unit-script-mysql-post-start (code=exited, status=1/FAILURE)
 Main PID: 20971 (code=exited, status=0/SUCCESS)
   Status: "MariaDB server is down"

Jun 27 12:50:12 hypnos mysqld[20971]: 2019-06-27 12:50:12 0 [Note] /nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/bin/mysqld (initiated by: unknown): Normal shutdown
Jun 27 12:50:12 hypnos mysqld[20971]: 2019-06-27 12:50:12 0 [Note] InnoDB: FTS optimize thread exiting.
Jun 27 12:50:12 hypnos mysqld[20971]: 2019-06-27 12:50:12 0 [Note] InnoDB: Starting shutdown...
Jun 27 12:50:12 hypnos mysqld[20971]: 2019-06-27 12:50:12 0 [Note] InnoDB: Dumping buffer pool(s) to /var/lib/mysql/ib_buffer_pool
Jun 27 12:50:12 hypnos mysqld[20971]: 2019-06-27 12:50:12 0 [Note] InnoDB: Buffer pool(s) dump completed at 190627 12:50:12
Jun 27 12:50:14 hypnos mysqld[20971]: 2019-06-27 12:50:14 0 [Note] InnoDB: Shutdown completed; log sequence number 2217442853; transaction id 6818308
Jun 27 12:50:14 hypnos mysqld[20971]: 2019-06-27 12:50:14 0 [Note] InnoDB: Removed temporary tablespace data file: "ibtmp1"
Jun 27 12:50:14 hypnos mysqld[20971]: 2019-06-27 12:50:14 0 [Note] /nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/bin/mysqld: Shutdown complete
Jun 27 12:50:14 hypnos systemd[1]: mysql.service: Failed with result 'exit-code'.
Jun 27 12:50:14 hypnos systemd[1]: Failed to start MySQL Server.
warning: error(s) occurred while switching to the new configuration
```
Is there anything missing or something I did wrong? Sorry if it's something trivial.
