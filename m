From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 14:16:38 +0000
Message-ID: <45432.c416241491@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416241491
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think it's the sporadic lua.h error you and @bhipple hit before:
```
In file included from ../../../texk/web2c/luatexdir/luasocket/src/auxiliar.c:8:
../../../texk/web2c/luatexdir/luasocket/src/auxiliar.h:32:10: fatal error: 'lua.h' file not found
#include "lua.h"
         ^~~~~~~
1 error generated.
make[2]: *** [Makefile:7258: luatexdir/luasocket/src/liblua53socket_a-auxiliar.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make[1]: *** [Makefile:16136: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make: *** [Makefile:4121: all] Error 2
builder for '/nix/store/9nwsv1s82gbsgjfxqlv5rdqgwbdg7by1-texlive-core-big.bin-2018.drv' failed with exit code 2
```
