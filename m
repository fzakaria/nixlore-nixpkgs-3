From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-base: ODBC is broken
Date: Thu, 17 Jan 2019 15:45:40 +0000
Message-ID: <54100.c455219411@nixpkgs.nixlore.dev>
In-Reply-To: <54100@nixpkgs.nixlore.dev>
References: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100#issuecomment-455219411
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to LD_LIBRARY_PATH does nothing.
```
9565  openat(AT_FDCWD, "/nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so", O_RDONLY|O_CLOEXEC) = 25
```
It opens the file fine.
```
$ cat x.log |grep -E 'open.*\('
...
9565  openat(AT_FDCWD, "/nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so", O_RDONLY|O_CLOEXEC) = 25             
9565  openat(AT_FDCWD, "/run/current-system/sw/lib/libodbcinst.so.2", O_RDONLY|O_CLOEXEC) = 25  
$
```
After successfully opening `libsqlite3odbc.so`, the only other attempted file open is `libodbcinst.so.2`.
