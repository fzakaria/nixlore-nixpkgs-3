From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-base: ODBC is broken
Date: Thu, 17 Jan 2019 15:51:24 +0000
Message-ID: <54100.c455221892@nixpkgs.nixlore.dev>
In-Reply-To: <54100@nixpkgs.nixlore.dev>
References: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100#issuecomment-455221892
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>$ cat x.log |grep -E 'open.*\('
>...
>9565  openat(AT_FDCWD, "/nix/store/ln3gc3r3gj16yc0kik84mxazx5bdlb0r-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so", O_RDONLY|O_CLOEXEC) = 25             
>9565  openat(AT_FDCWD, "/run/current-system/sw/lib/libodbcinst.so.2", O_RDONLY|O_CLOEXEC) = 25  
>$
>```
>After successfully opening `libsqlite3odbc.so`, the only other attempted file open is `libodbcinst.so.2`.

Maybe look for ENOENT (of any origin) after that open?
