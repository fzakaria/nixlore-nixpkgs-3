From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: update darwin patch
Date: Thu, 15 Feb 2018 16:46:14 +0000
Message-ID: <34990.c365987902@nixpkgs.nixlore.dev>
In-Reply-To: <34990@nixpkgs.nixlore.dev>
References: <34990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34990#issuecomment-365987902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34990&attempt_id=7d868cab-4a09-4c6b-8f0f-c19c6d571c01)

Partial log (click to expand)
```
        explicit_bzero(rnd, sizeof(rnd));       /* discard source seed */
        ^
1 warning and 2 errors generated.
make[2]: *** [Makefile:646: arc4random.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libbsd-0.8.7.drv-0/libbsd-0.8.7/src'
make[1]: *** [Makefile:409: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libbsd-0.8.7.drv-0/libbsd-0.8.7'
make: *** [Makefile:341: all] Error 2
builder for '/nix/store/wzagh4ns19f85040b17jl2yawjvrd076-libbsd-0.8.7.drv' failed with exit code 2
error: build of '/nix/store/wzagh4ns19f85040b17jl2yawjvrd076-libbsd-0.8.7.drv' failed
```
