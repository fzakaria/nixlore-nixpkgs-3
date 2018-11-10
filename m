From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyx: 0.1.4 -> 0.1.5
Date: Sat, 10 Nov 2018 09:36:06 +0000
Message-ID: <50084.c437571273@nixpkgs.nixlore.dev>
In-Reply-To: <50084@nixpkgs.nixlore.dev>
References: <50084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50084#issuecomment-437571273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50084&attempt_id=3c98276a-108a-470e-bb55-a0f14357f1bf)

Attempted: hyx

Partial log (click to expand)
```
common.c:73:9: warning: implicit declaration of function 'clock_gettime' is invalid in C99 [-Wimplicit-function-declaration]
    if (clock_gettime(CLOCK_MONOTONIC, &t))
        ^
common.c:73:23: error: use of undeclared identifier 'CLOCK_MONOTONIC'
    if (clock_gettime(CLOCK_MONOTONIC, &t))
                      ^
1 warning and 1 error generated.
make: *** [Makefile:14: hyx] Error 1
builder for '/nix/store/i4p7w7zfph8b1r9lj2pwdx5wfm5f4vy7-hyx-0.1.5.drv' failed with exit code 2
error: build of '/nix/store/i4p7w7zfph8b1r9lj2pwdx5wfm5f4vy7-hyx-0.1.5.drv' failed
```
