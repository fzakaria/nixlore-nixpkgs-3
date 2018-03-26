From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable gambit/gerbil on darwin
Date: Mon, 26 Mar 2018 22:58:44 +0000
Message-ID: <37895.c376338702@nixpkgs.nixlore.dev>
In-Reply-To: <37895@nixpkgs.nixlore.dev>
References: <37895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37895#issuecomment-376338702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37895&attempt_id=b96c5f7c-1460-4bcb-aaf4-4effa889ee9e)

Attempted: gambit, gerbil

Partial log (click to expand)
```
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -warnings -link -flat -o _gambit.c -preload _kernel.c _system.c _num.c _std.c _eval.c _io.c _nonstd.c _thread.c _repl.c
clang -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -O2 -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_io.o" -I. -DHAVE_CONFIG_H -D___GAMBITDIR="\"/nix/store/ha4sckpmy0x429f0p8pxxcnv9sknglyl-gambit-4.8.9\"" -D___SYS_TYPE_CPU="\"x86_64\"" -D___SYS_TYPE_VENDOR="\"apple\"" -D___SYS_TYPE_OS="\"darwin17.3.0\"" -D___CONFIGURE_COMMAND="\"./configure '--prefix=/nix/store/ha4sckpmy0x429f0p8pxxcnv9sknglyl-gambit-4.8.9' '--enable-single-host' '--enable-c-opt=-O2' '--enable-gcc-opts' '--enable-shared' '--enable-absolute-shared-libs' '--enable-poll' '--enable-openssl' '--enable-default-runtime-options=f8,-8,t8' 'CC=clang' 'CXX=clang++'"\" -D___OBJ_EXTENSION="\".o\"" -D___EXE_EXTENSION="\"\"" -D___BAT_EXTENSION="\"\"" -D___PRIMAL _io.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -O2 -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_num.o" -I. -DHAVE_CONFIG_H -D___GAMBITDIR="\"/nix/store/ha4sckpmy0x429f0p8pxxcnv9sknglyl-gambit-4.8.9\"" -D___SYS_TYPE_CPU="\"x86_64\"" -D___SYS_TYPE_VENDOR="\"apple\"" -D___SYS_TYPE_OS="\"darwin17.3.0\"" -D___CONFIGURE_COMMAND="\"./configure '--prefix=/nix/store/ha4sckpmy0x429f0p8pxxcnv9sknglyl-gambit-4.8.9' '--enable-single-host' '--enable-c-opt=-O2' '--enable-gcc-opts' '--enable-shared' '--enable-absolute-shared-libs' '--enable-poll' '--enable-openssl' '--enable-default-runtime-options=f8,-8,t8' 'CC=clang' 'CXX=clang++'"\" -D___OBJ_EXTENSION="\".o\"" -D___EXE_EXTENSION="\"\"" -D___BAT_EXTENSION="\"\"" -D___PRIMAL _num.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/cx6xw7n38hq6637plypwm6gknnf6awd0-gambit-4.8.9.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/wqa0limdjnnbsq1g2366aj2zarfdxvsy-gerbil-0.12-RELEASE.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cx6xw7n38hq6637plypwm6gknnf6awd0-gambit-4.8.9.drv', '/nix/store/wqa0limdjnnbsq1g2366aj2zarfdxvsy-gerbil-0.12-RELEASE.drv' failed
```
