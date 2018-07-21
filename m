From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 19:07:31 +0000
Message-ID: <43890.c406817345@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406817345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=39ddf131-b426-4c91-bb1d-2f992b63827d)

Attempted: pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

The following builds were skipped because they don't evaluate on x86_64-darwin: tests.cross.mingw32, tests.cross.mingwW64

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-gettext-0.19.8.1-x86_64-pc-mingw32.drv-0/gettext-0.19.8.1/gettext-tools/gnulib-lib'
make[3]: *** [Makefile:2024: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gettext-0.19.8.1-x86_64-pc-mingw32.drv-0/gettext-0.19.8.1/gettext-tools'
make[2]: *** [Makefile:1890: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gettext-0.19.8.1-x86_64-pc-mingw32.drv-0/gettext-0.19.8.1/gettext-tools'
make[1]: *** [Makefile:413: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gettext-0.19.8.1-x86_64-pc-mingw32.drv-0/gettext-0.19.8.1'
make: *** [Makefile:369: all] Error 2
builder for '/nix/store/jc8q2lzwlb2w3z7av6zp9mqcjbq99jgh-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jc8q2lzwlb2w3z7av6zp9mqcjbq99jgh-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```
