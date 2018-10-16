From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Tue, 16 Oct 2018 16:15:48 +0000
Message-ID: <48414.c430300647@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-430300647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=22088266-f3c0-4e18-aaf0-6c0c9a20d132)

Attempted: gatling, opentracker

Partial log (click to expand)
```
rm -f tryalloca.o
gcc -c gatling.c -o gatling.o -I. -pipe -Wall -O2 -fomit-frame-pointer -I/usr/local/include -DUSE_ZLIB
In file included from gatling.c:2:0:
gatling.h:7:10: fatal error: io.h: No such file or directory
 #include "io.h"
          ^~~~~~
compilation terminated.
make: *** [GNUmakefile:116: gatling.o] Error 1
builder for '/nix/store/rb2rymklw5wls785apxwdassnswv1nv7-gatling-0.15.drv' failed with exit code 2
error: build of '/nix/store/lng3rwdhyx4y0yh0qhnsd9ig0vvnf1nw-opentracker-2018-05-26.drv', '/nix/store/rb2rymklw5wls785apxwdassnswv1nv7-gatling-0.15.drv' failed
```
