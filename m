From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyx: 0.1.4 -> 0.1.5
Date: Fri, 09 Nov 2018 23:11:33 +0000
Message-ID: <50084.c437524443@nixpkgs.nixlore.dev>
In-Reply-To: <50084@nixpkgs.nixlore.dev>
References: <50084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50084#issuecomment-437524443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50084&attempt_id=1ae31e8d-6c53-470e-8d90-69aaecb0bf78)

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
builder for '/nix/store/fs142zs15ng6fxcb9nlsiw606pzhd64f-hyx-0.1.5.drv' failed with exit code 2
error: build of '/nix/store/fs142zs15ng6fxcb9nlsiw606pzhd64f-hyx-0.1.5.drv' failed
```
