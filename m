From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 16:58:45 +0000
Message-ID: <43890.c406809712@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406809712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=adec2dcc-3e3a-4a54-8354-054d9d360ad1)

Attempted: pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

The following builds were skipped because they don't evaluate on x86_64-darwin: tests.cross.mingw32, tests.cross.mingwW64

Partial log (click to expand)
```
x86_64-pc-mingw32-strip is /nix/store/mm0p87ns3yg0wr0w2w7grpyi8ava0w8c-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/gqv44b2n7iifn4ayfgjav957jllm0bp4-openssl-1.0.2o-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/gqv44b2n7iifn4ayfgjav957jllm0bp4-openssl-1.0.2o-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/mm0p87ns3yg0wr0w2w7grpyi8ava0w8c-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/j8pdl68ia841xf33rcjmq2az85764yns-openssl-1.0.2o-x86_64-pc-mingw32/lib
patching script interpreter paths in /nix/store/j8pdl68ia841xf33rcjmq2az85764yns-openssl-1.0.2o-x86_64-pc-mingw32
gzipping man pages under /nix/store/zy65gq8lx3izh2884jnii9sjniarqhda-openssl-1.0.2o-x86_64-pc-mingw32-man/share/man/
x86_64-pc-mingw32-strip is /nix/store/mm0p87ns3yg0wr0w2w7grpyi8ava0w8c-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
patching script interpreter paths in /nix/store/zy65gq8lx3izh2884jnii9sjniarqhda-openssl-1.0.2o-x86_64-pc-mingw32-man
[31;1merror:[0m build of '/nix/store/jc8q2lzwlb2w3z7av6zp9mqcjbq99jgh-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```
