From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unixODBC drivers for sqlite seem to be broken
Date: Mon, 11 Nov 2019 22:33:21 +0000
Message-ID: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to make simple examples work with unixODBC drivers for sqlite and mariadb. Postgres does seem to work.

Nixos config:

``` nix
environment.systemPackages = with pkgs; [
      sqlite
      mariadb
      postgresql
      unixODBC
      unixODBCDrivers.mariadb
      unixODBCDrivers.sqlite
      unixODBCDrivers.psql
];

  environment.unixODBCDrivers = with pkgs.unixODBCDrivers; [ mariadb sqlite psql ];

  environment.etc."odbc.ini".text = ''
[localdb1]
Driver = SQLite
Database = /home/jamie/localdb.sqlite

[localdb2]
Description = localdb2
Driver = MariaDB
Database = localdb
Server = 127.0.0.1
Uid = root
Password =
Port = 3306

[localdb3]
Description = localdb3
Driver = PostgreSQL
Database = localdb
Server = 127.0.0.1
Uid = root
Password =
Port = 5432
  '';
```

Testing examples:

``` bash
jamie@machine:~$ slencheck localdb1
slencheck: error from driver calling SQLConnect
	[01000]:0:[unixODBC][Driver Manager]Can't open lib '/nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so' : file not found
jamie@machine:~$ slencheck localdb2
slencheck: error from driver calling SQLConnect
	[01000]:0:[unixODBC][Driver Manager]Can't open lib '/nix/store/q6lpjiapj1w3d9pmhzmq7p60sq29ivpk-mariadb-connector-odbc-3.1.2/lib/libmaodbc.so' : file not found
jamie@machine:~$ slencheck localdb3
slencheck: sizeof(SQLLEN) == 8
slencheck: driver manager and driver matched

jamie@machine:~$ isql localdb1
[ISQL]ERROR: Could not SQLConnect
jamie@machine:~$ isql localdb2
[ISQL]ERROR: Could not SQLConnect
jamie@machine:~$ isql localdb3
+---------------------------------------+
| Connected!                            |
|                                       |
| sql-statement                         |
| help [tablename]                      |
| quit                                  |
|                                       |
+---------------------------------------+
SQL> 
```

The mentioned files do exist and don't seem to have any broken links:

``` bash
jamie@machine:~$ ls -l /nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so
lrwxrwxrwx 2 root root 24 Jan  1  1970 /nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so -> libsqlite3odbc-0.9993.so

jamie@machine:~$ ldd /nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc-0.9993.so 
	linux-vdso.so.1 (0x00007f8cf2ff3000)
	libodbcinst.so.2 => /nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libodbcinst.so.2 (0x00007f8cf2fa1000)
	libpthread.so.0 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libpthread.so.0 (0x00007f8cf2f80000)
	libc.so.6 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libc.so.6 (0x00007f8cf2dca000)
	libdl.so.2 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libdl.so.2 (0x00007f8cf2dc5000)
	/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f8cf2ff5000)

jamie@machine:~$ ls -l /nix/store/q6lpjiapj1w3d9pmhzmq7p60sq29ivpk-mariadb-connector-odbc-3.1.2/lib/libmaodbc.so
-r-xr-xr-x 2 root root 675672 Jan  1  1970 /nix/store/q6lpjiapj1w3d9pmhzmq7p60sq29ivpk-mariadb-connector-odbc-3.1.2/lib/libmaodbc.so

jamie@machine:~$ ldd /nix/store/q6lpjiapj1w3d9pmhzmq7p60sq29ivpk-mariadb-connector-odbc-3.1.2/lib/libmaodbc.so
	linux-vdso.so.1 (0x00007fff2b1d6000)
	libodbcinst.so.2 => /nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libodbcinst.so.2 (0x00007f547e96c000)
	libm.so.6 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libm.so.6 (0x00007f547e7d6000)
	libssl.so.1.1 => /nix/store/2jkwakvf8wnprfs40nlr9gjkzfqyndcn-openssl-1.1.1d/lib/libssl.so.1.1 (0x00007f547e740000)
	libcrypto.so.1.1 => /nix/store/2jkwakvf8wnprfs40nlr9gjkzfqyndcn-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007f547e457000)
	libc.so.6 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libc.so.6 (0x00007f547e2a1000)
	libdl.so.2 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libdl.so.2 (0x00007f547e29c000)
	libpthread.so.0 => /nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libpthread.so.0 (0x00007f547e279000)
	/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f547ea27000)
```

**Metadata**

```
jamie@machine:~$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 20.03pre197685.f35f0880f2c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jamie): `""`
 - channels(root): `"nixos-20.03pre197685.f35f0880f2c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73258
