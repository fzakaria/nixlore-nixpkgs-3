From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abootimg: init at 0.6
Date: Mon, 23 Apr 2018 12:06:13 +0000
Message-ID: <39362.c383551777@nixpkgs.nixlore.dev>
In-Reply-To: <39362@nixpkgs.nixlore.dev>
References: <39362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39362#issuecomment-383551777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39362&attempt_id=6b6bdf5e-6415-4463-a0d2-099d3e50cbf9)

Attempted: abootimg

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash
clang -O3 -Wall -DHAS_BLKID  -c -o abootimg.o abootimg.c
abootimg.c:51:10: fatal error: 'blkid/blkid.h' file not found
#include <blkid/blkid.h>
         ^~~~~~~~~~~~~~~
1 error generated.
make: *** [<builtin>: abootimg.o] Error 1
builder for '/nix/store/8s7rnh0lxh1c11y0x2i125gfwy0qkys4-abootimg-0.6.drv' failed with exit code 2
error: build of '/nix/store/8s7rnh0lxh1c11y0x2i125gfwy0qkys4-abootimg-0.6.drv' failed
```
