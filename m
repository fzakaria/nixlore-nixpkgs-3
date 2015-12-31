From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Thu, 31 Dec 2015 21:25:32 +0000
Message-ID: <11863.c168250044@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-168250044
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin i don't configured anything special to use a sandbox.

now building from master, took 5 hours to build every dependency, fails at the end:

```
[...]
-- Installing: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/etc/mysql/init.d/mysql
-- Installing: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/etc/mysql/my.cnf
post-installation fixup
gzipping man pages in /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9
stripping (with flags -S) in /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/msql2mysql
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_config
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_convert_table_format
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_find_rows
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_fix_extensions
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_install_db
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_secure_installation
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_setpermission
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_zap
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqlaccess
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqld_multi
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqld_safe
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqldumpslow
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqlhotcopy
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mytop
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_common
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_mysqldump
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_rsync
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_xtrabackup
strip: can't process non-object and non-archive file: /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_xtrabackup-v2
patching script interpreter paths in /nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_convert_table_format: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_find_rows: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_fix_extensions: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_install_db: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_setpermission: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_zap: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqlaccess: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqld_multi: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqld_safe: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqldumpslow: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysqlhotcopy: interpreter directive changed from "/usr/bin/perl" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mytop: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/gi03wjqsm00z4j68yxqllcsx8ld2yi1g-perl-5.20.3/bin/perl -w "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_mysqldump: interpreter directive changed from "/bin/bash -ue" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash -ue "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_rsync: interpreter directive changed from "/bin/bash -ue" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash -ue "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_xtrabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash -ue "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/wsrep_sst_xtrabackup-v2: interpreter directive changed from "/bin/bash -ue" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash -ue "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/etc/mysql/init.d/mysql: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/share/mysql/binary-configure: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/share/mysql/wsrep_notify: interpreter directive changed from "/bin/sh -eu" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh -eu "
/nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/lib/libmysqlclient.18.dylib: fixing dylib
/nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/lib/libmysqld.18.dylib: fixing dylib
gzipping man pages in /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib
stripping (with flags -S) in /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/lib  /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/bin
strip: can't process non-object and non-archive file: /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/lib/mysql/plugin/daemon_example.ini
strip: can't process non-object and non-archive file: /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/bin/mysql_config
patching script interpreter paths in /nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib
/nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/sh  "
building path(s) ‘/nix/store/4daa67vbh1caksbf7pgf3qkz8adhnb2x-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/bin/mysql_config’ and ‘/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/kgrxi3hl971485s4bxldn0mwjp50za51-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/kgrxi3hl971485s4bxldn0mwjp50za51-user-environment.drv’ failed
```

maybe not important but i am on another computer with OS X 10.10.5.
