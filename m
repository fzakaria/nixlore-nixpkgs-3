From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 06:57:48 +0000
Message-ID: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to make this succeed:
```
nix-build --arg crossSystem '(import <nixpkgs/lib>).systems.examples.musl64' -A netbsd.compat
```
The first issue I encountered is that coreutils don't build for musl, but luckily they are only needed for the build platform. Here:
```
nativeBuildInputs = [ makeMinimal ];
makeFlags = [ "INSTALL=${coreutils}/bin/install" ];
```
I could have added `coreutils` to `nativeBuildInputs` and deleted `makeFlags`, but the definition seems to be making a point of using them only for `install`, so I have qualified them with `buildPackages`.

The next issue is that `netbsd.compat` configure fails to find `zlib.h`. From `config.log`:
```
configure:2220: checking for zlib.h
configure:2230: x86_64-unknown-linux-musl-gcc -E  conftest.c
configure:2227:10: fatal error: zlib.h: No such file or directory
 #include "confdefs.h"
          ^~~~~~~~
compilation terminated.
configure:2236: $? = 1
configure: failed program was:
#line 2226 "configure"
#include "confdefs.h"
#include <zlib.h>
configure:2255: result: no
configure:2260: error: zlib must be installed in a compiler-visible path
```
My test using the environment of the failed build:
```
$ echo '#include <zlib.h>' > test.c
$ x86_64-unknown-linux-musl-gcc -c test.c
test.c:1:10: fatal error: zlib.h: No such file or directory
 #include <zlib.h>
          ^~~~~~~~
compilation terminated.
$ env | grep zlib
NIX_TARGET_LDFLAGS= -L/nix/store/n1gw5s811sz37c8b9204nbmrpiqql2sr-zlib-1.2.11-x86_64-unknown-linux-musl-dev/lib -L/nix/store/64nyx4j4h1947vrvyn92ja3jchyq1g0b-zlib-1.2.11-x86_64-unknown-linux-musl/lib
NIX_TARGET_CFLAGS_COMPILE= -isystem /nix/store/n1gw5s811sz37c8b9204nbmrpiqql2sr-zlib-1.2.11-x86_64-unknown-linux-musl-dev/include
buildInputs=/nix/store/n1gw5s811sz37c8b9204nbmrpiqql2sr-zlib-1.2.11-x86_64-unknown-linux-musl-dev
```
So the issue is that `x86_64-unknown-linux-musl-gcc` is not using `NIX_TARGET_CFLAGS_COMPILE`, but I am not sure what exactly goes wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41537
base-commit: 46dfe1eca806defde9a13fb8a94254ba5b086f7a
