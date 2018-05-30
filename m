From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to Gambit and Gerbil
Date: Wed, 30 May 2018 19:28:59 +0000
Message-ID: <41253.c393287924@nixpkgs.nixlore.dev>
In-Reply-To: <41253@nixpkgs.nixlore.dev>
References: <41253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41253#issuecomment-393287924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41253&attempt_id=4011d5a8-c83d-4109-9f7c-548bbc8180cf)

Attempted: gambit, gambit-unstable, gerbil, gerbil-unstable

Partial log (click to expand)
```
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -warnings -link -flat -o _gambit.c -preload _kernel.c _system.c _num.c _std.c _eval.c _io.c _nonstd.c _thread.c _repl.c
clang -O2 -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_io.o" -I. -DHAVE_CONFIG_H -D___GAMBITDIR="\"/nix/store/v2f2dl4livc3yg6a5bam6hk9zmjq71g2-gambit-unstable-2018-05-30\"" -D___SYS_TYPE_CPU="\"x86_64\"" -D___SYS_TYPE_VENDOR="\"apple\"" -D___SYS_TYPE_OS="\"darwin16.3.0\"" -D___CONFIGURE_COMMAND="\"./configure '--prefix=/nix/store/v2f2dl4livc3yg6a5bam6hk9zmjq71g2-gambit-unstable-2018-05-30' '--enable-single-host' '--enable-c-opt=-O2' '--enable-gcc-opts' '--enable-shared' '--enable-absolute-shared-libs' '--enable-poll' '--enable-openssl' '--enable-default-runtime-options=f8,-8,t8' 'CC=clang' 'CXX=clang++'"\" -D___OBJ_EXTENSION="\".o\"" -D___EXE_EXTENSION="\"\"" -D___BAT_EXTENSION="\"\"" -D___PRIMAL _io.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -O2 -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_num.o" -I. -DHAVE_CONFIG_H -D___GAMBITDIR="\"/nix/store/v2f2dl4livc3yg6a5bam6hk9zmjq71g2-gambit-unstable-2018-05-30\"" -D___SYS_TYPE_CPU="\"x86_64\"" -D___SYS_TYPE_VENDOR="\"apple\"" -D___SYS_TYPE_OS="\"darwin16.3.0\"" -D___CONFIGURE_COMMAND="\"./configure '--prefix=/nix/store/v2f2dl4livc3yg6a5bam6hk9zmjq71g2-gambit-unstable-2018-05-30' '--enable-single-host' '--enable-c-opt=-O2' '--enable-gcc-opts' '--enable-shared' '--enable-absolute-shared-libs' '--enable-poll' '--enable-openssl' '--enable-default-runtime-options=f8,-8,t8' 'CC=clang' 'CXX=clang++'"\" -D___OBJ_EXTENSION="\".o\"" -D___EXE_EXTENSION="\"\"" -D___BAT_EXTENSION="\"\"" -D___PRIMAL _num.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/52493l2yr88v46n7l88aa19mynyg5njf-gambit-unstable-2018-05-30.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/86lssa9by6xbkdjz6kjb2hmmn5mi1vlm-gerbil-unstable-2018-05-12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/47vbg34sljx0926s7mcsdjx14cxq5qm3-gambit-4.8.9.drv', '/nix/store/52493l2yr88v46n7l88aa19mynyg5njf-gambit-unstable-2018-05-30.drv', '/nix/store/61da2blp7v24l1hc39788rfj1dx5zg0n-gerbil-0.12-RELEASE.drv', '/nix/store/86lssa9by6xbkdjz6kjb2hmmn5mi1vlm-gerbil-unstable-2018-05-12.drv' failed
```
