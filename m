From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building GHC with nix-shell errors on macOS 10.12
Date: Mon, 04 Sep 2017 20:27:14 +0000
Message-ID: <28997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28997
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run a nix-shell
```
nix-shell '<nixpkgs>' -A haskell.compiler.ghcHEAD
```
inside the ghc repository, then run `patchPhase`, `configurePhase`, and `buildPhase`, it fails building with the following:
```
"inplace/bin/ghc-stage1" -optc-fno-stack-protector -optc-Wall -optc-Wall -optc-Wextra -optc-Wstrict-prototypes -optc-Wmissing-prototypes -optc-Wmissing-declarations -optc-Winline -optc-Waggregate-return -optc-Wpointer-arith -optc-Wmissing-noreturn -optc-Wnested-externs -optc-Wredundant-decls -optc-Iincludes -optc-Iincludes/dist -optc-Iincludes/dist-derivedconstants/header -optc-Iincludes/dist-ghcconstants/header -optc-Irts -optc-Irts/dist/build -optc-DCOMPILING_RTS -optc-fno-strict-aliasing -optc-fno-common -optc-DDTRACE -optc-Irts/dist/build/./autogen -optc-Wno-unknown-pragmas -optc-O2 -optc-fomit-frame-pointer -optc-g -optc-DRtsWay=\"rts_v\" -static  -O0 -H64m -Wall   -Iincludes -Iincludes/dist -Iincludes/dist-derivedconstants/header -Iincludes/dist-ghcconstants/header -Irts -Irts/dist/build -DCOMPILING_RTS -this-unit-id rts -dcmm-lint  -DDTRACE     -i -irts -irts/dist/build -Irts/dist/build -irts/dist/build/./autogen -Irts/dist/build/./autogen            -O2 -Wcpp-undef    -Wnoncanonical-monad-instances  -c rts/posix/GetTime.c -o rts/dist/build/posix/GetTime.o

rts/posix/GetTime.c:88:11: error:
     warning: implicit declaration of function 'clock_gettime' is invalid in C99 [-Wimplicit-function-declaration]
        res = clock_gettime(CLOCK_ID, &ts);
              ^
   |
88 |     res = clock_gettime(CLOCK_ID, &ts);
   |           ^

rts/posix/GetTime.c:88:11: error:
     warning: this function declaration is not a prototype [-Wstrict-prototypes]
   |
88 |     res = clock_gettime(CLOCK_ID, &ts);
   |           ^

rts/posix/GetTime.c:88:25: error:
     error: use of undeclared identifier 'CLOCK_MONOTONIC'
        res = clock_gettime(CLOCK_ID, &ts);
                            ^
   |
88 |     res = clock_gettime(CLOCK_ID, &ts);
   |                         ^

rts/posix/Clock.h:25:20: error:
     note: expanded from macro 'CLOCK_ID'
   |
25 | #  define CLOCK_ID CLOCK_MONOTONIC
   |                    ^
#  define CLOCK_ID CLOCK_MONOTONIC
                   ^
2 warnings and 1 error generated.
```
I thought this might be related to some problems outlined in https://github.com/NixOS/nixpkgs/issues/18506 but apparently that's been fixed for a while. Am I missing a step in building in a nix shell?

### Steps to reproduce
```sh
git clone git@github.com:ghc/ghc.git
cd ghc
git submodule update --init # see https://ghc.haskell.org/trac/ghc/wiki/Building/GettingTheSources#CloningfromGitHub
nix-shell '<nixpkgs>' -A haskell.compiler.ghcHEAD
patchPhase
configurePhase
buildPhase
```
## Technical details

* System: **macOS Sierra 10.12.6**
* Nix version: `nix-env (Nix) 1.11.11`
* Nixpkgs version: `"18.03pre-git"`
* Sandboxing enabled: (Not sure; how do I check for this on darwin?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28997
