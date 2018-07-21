From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 15:29:12 +0000
Message-ID: <43890.c406803952@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406803952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=3269ce4f-510f-449f-b490-7d39758a424e)

Attempted: tests.cross.mingw32, pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

The following builds were skipped because they don't evaluate on aarch64-linux: tests.cross.mingwW64

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ral62cmbpn0dr65qhgy452yq9h4pf1yc-openssl-1.0.2o-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/2nnhakzbj74mr75vi6amqqf46pkllr4z-openssl-1.0.2o-x86_64-pc-mingw32
x86_64-pc-mingw32-strip is /nix/store/hsvrlz6y4xpqhdxll3p77zakrwmmd2fp-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/2nnhakzbj74mr75vi6amqqf46pkllr4z-openssl-1.0.2o-x86_64-pc-mingw32/lib
patching script interpreter paths in /nix/store/2nnhakzbj74mr75vi6amqqf46pkllr4z-openssl-1.0.2o-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/5ifh8mck01lp4hzigmqkdq35m16l2msh-openssl-1.0.2o-x86_64-pc-mingw32-man
gzipping man pages under /nix/store/5ifh8mck01lp4hzigmqkdq35m16l2msh-openssl-1.0.2o-x86_64-pc-mingw32-man/share/man/
x86_64-pc-mingw32-strip is /nix/store/hsvrlz6y4xpqhdxll3p77zakrwmmd2fp-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
patching script interpreter paths in /nix/store/5ifh8mck01lp4hzigmqkdq35m16l2msh-openssl-1.0.2o-x86_64-pc-mingw32-man
error: build of '/nix/store/9a0islhwak25r9kz8hby63sx0rcy47ma-test-hello-2.10-i686-pc-mingw32.drv', '/nix/store/asc1a11vyjjq68n61sp9d4qd2vgq8b7s-test-file-5.33-winlinks-i686-pc-mingw32.drv', '/nix/store/vp9p01dgd60w8bqrfrq558ml0pqi2m1i-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```
