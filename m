From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 15:29:15 +0000
Message-ID: <43890.c406803956@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406803956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=7b2b1cb7-0d1a-4f34-8982-fef25db914ed)

Attempted: tests.cross.mingw32, pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

The following builds were skipped because they don't evaluate on aarch64-linux: tests.cross.mingwW64

Partial log (click to expand)
```
make[4]: Leaving directory '/build/gettext-0.19.8.1/gettext-tools/gnulib-lib'
make[3]: *** [Makefile:2024: all-recursive] Error 1
make[3]: Leaving directory '/build/gettext-0.19.8.1/gettext-tools'
make[2]: *** [Makefile:1890: all] Error 2
make[2]: Leaving directory '/build/gettext-0.19.8.1/gettext-tools'
make[1]: *** [Makefile:413: all-recursive] Error 1
make[1]: Leaving directory '/build/gettext-0.19.8.1'
make: *** [Makefile:369: all] Error 2
builder for '/nix/store/vp9p01dgd60w8bqrfrq558ml0pqi2m1i-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed with exit code 2
error: build of '/nix/store/9a0islhwak25r9kz8hby63sx0rcy47ma-test-hello-2.10-i686-pc-mingw32.drv', '/nix/store/asc1a11vyjjq68n61sp9d4qd2vgq8b7s-test-file-5.33-winlinks-i686-pc-mingw32.drv', '/nix/store/vp9p01dgd60w8bqrfrq558ml0pqi2m1i-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```
