From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cl: 1.2.3 -> 1.2.4
Date: Wed, 03 Oct 2018 20:38:03 +0000
Message-ID: <47802.c426793026@nixpkgs.nixlore.dev>
In-Reply-To: <47802@nixpkgs.nixlore.dev>
References: <47802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47802#issuecomment-426793026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47802&attempt_id=18303e74-a7f0-4e8a-90e7-d70b82544c23)

Attempted: cl

Partial log (click to expand)
```
make[1]: Entering directory '/build/source/c_src'
gcc -c -ocl_nif.o -I/usr/include/nvidia-current -I/opt/AMDAPP/include -O3 -fPIC -m64 -Wall -Wextra -Wswitch-default -Wswitch-enum -D_THREAD_SAFE -D_REENTRANT -fno-common -Wno-deprecated-declarations -Wno-missing-field-initializers -I"/nix/store/b4kqx9k7hfzcv52dx5ld2iyhilxdidrz-erlang-20.3.8.9/lib/erlang/usr/include" cl_nif.c
gcc: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:189: cl_nif.o] Error 1
make[1]: Leaving directory '/build/source/c_src'
make: *** [Makefile:168: all] Error 2
make: Leaving directory '/build/source/c_src'
ERROR: Command [compile] failed!
builder for '/nix/store/g5xshp8xj0if72l58s9f7s25kbwqrdj2-cl-1.2.4.drv' failed with exit code 1
error: build of '/nix/store/g5xshp8xj0if72l58s9f7s25kbwqrdj2-cl-1.2.4.drv' failed
```
