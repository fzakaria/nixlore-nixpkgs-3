From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kore: fix build with gcc7
Date: Sat, 10 Mar 2018 18:00:28 +0000
Message-ID: <36763.c372050179@nixpkgs.nixlore.dev>
In-Reply-To: <36763@nixpkgs.nixlore.dev>
References: <36763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36763#issuecomment-372050179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36763&attempt_id=fc0eff66-f4d0-445e-9f7a-ffbceaf6feb9)

Attempted:

 - kore

Skipped because they don't instantiate on this system: _none_

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: -j1 -l1 SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash PREFIX=\$\(out\)
clang -Wall -Werror -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wsign-compare -Iincludes -std=c99 -pedantic -DPREFIX='"/nix/store/if763cm88s8sbyz22cxlxm80chlx0s0r-kore-2.0.0"' -O2 -I/opt/local/include/ -I/usr/local/opt/openssl/include -c src/kore.c -o obj/kore.o
error: unknown warning option '-Werror=pointer-compare' [-Werror,-Wunknown-warning-option]
make: *** [Makefile:106: obj/kore.o] Error 1
builder for '/nix/store/4v716izbjkj6iq2wlnv5mf4x403bxw74-kore-2.0.0.drv' failed with exit code 2
error: build of '/nix/store/4v716izbjkj6iq2wlnv5mf4x403bxw74-kore-2.0.0.drv' failed
```
