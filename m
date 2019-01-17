From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-base: ODBC is broken
Date: Thu, 17 Jan 2019 14:09:34 +0000
Message-ID: <54100.c455184272@nixpkgs.nixlore.dev>
In-Reply-To: <54100@nixpkgs.nixlore.dev>
References: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100#issuecomment-455184272
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things get further with
```
LD_LIBRARY_PATH=/run/current-system/sw/lib:$LD_LIBRARY_PATH libreoffice --base
```
The available databases can be listed.
Pressing 'Test Connection', however yields:
```
SQL Status: 01000

[unixODBC][Driver Manager]Can't open lib '/nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so' : file not found
```
which is strange because that file exists:
```
$ ls -l /nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/
total 340
-r-xr-xr-x 1 root root  25176 Jan  1  1970 libsqlite3_mod_blobtoxy-0.9993.so
-r-xr-xr-x 1 root root   1080 Jan  1  1970 libsqlite3_mod_blobtoxy.la
lrwxrwxrwx 1 root root     33 Jan  1  1970 libsqlite3_mod_blobtoxy.so -> libsqlite3_mod_blobtoxy-0.9993.so
-r-xr-xr-x 1 root root  25864 Jan  1  1970 libsqlite3_mod_csvtable-0.9993.so
-r-xr-xr-x 1 root root   1080 Jan  1  1970 libsqlite3_mod_csvtable.la
lrwxrwxrwx 1 root root     33 Jan  1  1970 libsqlite3_mod_csvtable.so -> libsqlite3_mod_csvtable-0.9993.so
-r-xr-xr-x 1 root root  34224 Jan  1  1970 libsqlite3_mod_impexp-0.9993.so
-r-xr-xr-x 1 root root   1068 Jan  1  1970 libsqlite3_mod_impexp.la
lrwxrwxrwx 1 root root     31 Jan  1  1970 libsqlite3_mod_impexp.so -> libsqlite3_mod_impexp-0.9993.so
-r-xr-xr-x 1 root root  32016 Jan  1  1970 libsqlite3_mod_zipfile-0.9993.so
-r-xr-xr-x 1 root root   1078 Jan  1  1970 libsqlite3_mod_zipfile.la
lrwxrwxrwx 1 root root     32 Jan  1  1970 libsqlite3_mod_zipfile.so -> libsqlite3_mod_zipfile-0.9993.so
-r-xr-xr-x 1 root root 198816 Jan  1  1970 libsqlite3odbc-0.9993.so
-r-xr-xr-x 1 root root   1128 Jan  1  1970 libsqlite3odbc.la
lrwxrwxrwx 1 root root     24 Jan  1  1970 libsqlite3odbc.so -> libsqlite3odbc-0.9993.so
```
It's not a missing dependency either:
```
$ ldd /nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so 
	linux-vdso.so.1 (0x00007fff1b7c3000)
	libodbcinst.so.2 => /nix/store/6hchbqdhf669d5jxkrm1ib67w28px6na-unixODBC-2.3.7/lib/libodbcinst.so.2 (0x00007f2a12d28000)
	libdl.so.2 => /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libdl.so.2 (0x00007f2a12b20000)
	libpthread.so.0 => /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libpthread.so.0 (0x00007f2a12900000)
	libc.so.6 => /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6 (0x00007f2a12548000)
	/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f2a13178000)
```
