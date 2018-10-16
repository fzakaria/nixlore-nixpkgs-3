From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Tue, 16 Oct 2018 16:15:02 +0000
Message-ID: <48414.c430300378@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-430300378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=9bd2ea6e-edb4-44a9-b231-4b84456a8c84)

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
builder for '/nix/store/7h46hg2yf9fmfl1958d27ahw0p00108k-gatling-0.15.drv' failed with exit code 2
error: build of '/nix/store/7h46hg2yf9fmfl1958d27ahw0p00108k-gatling-0.15.drv', '/nix/store/cs2yhl74m9myiacnbdw0d7ciax5a0d57-opentracker-2018-05-26.drv' failed
```
