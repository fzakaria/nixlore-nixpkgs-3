From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.71 -> 0.73, fixing CVE-2019-17069
Date: Thu, 17 Oct 2019 01:18:00 +0000
Message-ID: <71270.r302959074@nixpkgs.nixlore.dev>
In-Reply-To: <71270@nixpkgs.nixlore.dev>
References: <71270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71270#pullrequestreview-302959074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build on darwin
```
mv -f $depbase.Tpo $depbase.Po
./../unix/uxpty.c:16:10: fatal error: 'utmp.h' file not found
#include <utmp.h>
         ^~~~~~~~
1 error generated.
make[1]: *** [Makefile:1906: unix/uxpty.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-putty-0.73.drv-0/putty-0.73/unix'
make: *** [Makefile:1409: all] Error 2
builder for '/nix/store/h69qx5d5nqsfidxdap5gfmm39i8i5g6w-putty-0.73.drv' failed with exit code 2
error: build of '/nix/store/h69qx5d5nqsfidxdap5gfmm39i8i5g6w-putty-0.73.drv' failed
```
you may have to pass a gccstdenv to get this to build on darwin. I can't find utmp.h anywhere else
