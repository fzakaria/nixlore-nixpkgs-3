From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxel: 0.8.0 -> 0.8.1
Date: Sat, 13 Oct 2018 13:54:06 +0000
Message-ID: <47789.c429543838@nixpkgs.nixlore.dev>
In-Reply-To: <47789@nixpkgs.nixlore.dev>
References: <47789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47789#issuecomment-429543838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47789&attempt_id=9b6e44ec-a787-49d7-bf4f-8b768e90d27e)

Attempted: goxel

Partial log (click to expand)
```
clang -o src/main.o -c -std=gnu99 -Wall -Wno-unknow-pragma -Wno-unknown-warning-option -DINI_HANDLER_LINENO=1 -Werror -O3 -DNDEBUG -DHAVE_LIBPNG=1 -DCYCLES_STD_UNORDERED_MAP "-DCCL_NAMESPACE_BEGIN=namespace ccl {" -DCCL_NAMESPACE_END=} -DWITH_CUDA_DYNLOAD -DWITHOUT_OPENIMAGEIO -DWITH_GLEW_MX -DWITH_CYCLES -Wno-sign-compare -Wno-strict-aliasing -Wno-uninitialized -Wno-overloaded-virtual -Isrc -Iext_src/uthash -Iext_src/stb -Iext_src/noc -Iext_src/inih -Iext_src/cycles/src -Iext_src/cycles/third_party/atomic src/main.c
src/main.c:48:10: fatal error: 'argp.h' file not found
#include <argp.h>
         ^~~~~~~~
1 error generated.
scons: *** [src/main.o] Error 1
scons: building terminated because of errors.
make: *** [Makefile:8: release] Error 2
builder for '/nix/store/asyw6sf21jj1c5mdv0hr0387k6rv4lm6-goxel-0.8.1.drv' failed with exit code 2
error: build of '/nix/store/asyw6sf21jj1c5mdv0hr0387k6rv4lm6-goxel-0.8.1.drv' failed
```
