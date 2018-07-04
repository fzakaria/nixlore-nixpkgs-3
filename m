From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxt-app: 1.27 -> 1.28
Date: Wed, 04 Jul 2018 04:03:20 +0000
Message-ID: <42974.c402356815@nixpkgs.nixlore.dev>
In-Reply-To: <42974@nixpkgs.nixlore.dev>
References: <42974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42974#issuecomment-402356815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42974&attempt_id=aa4ea8ee-a880-4ae1-a59b-b54fddbcfcd2)

Attempted: mxt-app

Partial log (click to expand)
```
clang -DHAVE_CONFIG_H -I.    -I./src -DMXT_VERSION=\"1.28\" -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0 -D_GNU_SOURCE=1 -DNDEBUG  -g -O2 -c -o src/mxt-app/polyfit.o src/mxt-app/polyfit.c
clang -DHAVE_CONFIG_H -I.    -I./src -DMXT_VERSION=\"1.28\" -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0 -D_GNU_SOURCE=1 -DNDEBUG  -g -O2 -c -o src/mxt-app/menu.o src/mxt-app/menu.c
src/mxt-app/menu.c:32:10: fatal error: 'stdio_ext.h' file not found
#include <stdio_ext.h>
         ^~~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:1076: src/mxt-app/menu.o] Error 1
make: *** [Makefile:724: all] Error 2
builder for '/nix/store/5dyz21lbvsz0m5f6xkbbs50v126a2rzk-mxt-app-1.28.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/5dyz21lbvsz0m5f6xkbbs50v126a2rzk-mxt-app-1.28.drv' failed
```
