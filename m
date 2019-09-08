From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squashfsTools: 4.4dev_20180612 -> 4.4
Date: Sun, 08 Sep 2019 16:53:27 +0000
Message-ID: <68275.c529220924@nixpkgs.nixlore.dev>
In-Reply-To: <68275@nixpkgs.nixlore.dev>
References: <68275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68275#issuecomment-529220924
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re darwin support: macos 10.13 is unhappy:
```
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/9jd5ihjm10rwm3m6aj1wwbyx7f3cc902-bash-4.4-p23/bin/bash XZ_SUPPORT=1 ZSTD_SUPPORT=1
  clang -O2  -I. -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_GNU_SOURCE -DCOMP_DEFAULT=\"gzip\" -Wall -DGZIP_SUPPORT -DXZ_SUPPORT -DZSTD_SUPPORT -DXATTR_SUPPORT -DXATTR_DEFAULT -DREPRODUCIBLE_DEFAULT   -c -o mksquashfs.o mksquashfs.c
  mksquashfs.c:38:10: fatal error: 'sys/sysmacros.h' file not found
  #include <sys/sysmacros.h>
           ^~~~~~~~~~~~~~~~~
  1 error generated.
  make: *** [<builtin>: mksquashfs.o] Error 1
```
