From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Sat, 24 Feb 2018 14:42:11 +0000
Message-ID: <35429.c368232880@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-368232880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35429&attempt_id=36c26d0d-9a7d-49d0-8768-4b640de01615)

Partial log (click to expand)
```
raco setup:      /nix/store/2j30avvbvnahw9k5s0mvhf1cx5w82a5v-racket-6.12/share/racket/pkgs/htdp-lib/2htdp/image.rkt: [traversing imports]
raco setup:      /nix/store/2j30avvbvnahw9k5s0mvhf1cx5w82a5v-racket-6.12/share/racket/collects/racket/private/more-scheme.rkt:148:2: call-with-break-parameterization
raco setup:      .../more-scheme.rkt:261:28
raco setup:      /nix/store/2j30avvbvnahw9k5s0mvhf1cx5w82a5v-racket-6.12/share/racket/pkgs/sandbox-lib/racket/sandbox.rkt:861:5: loop
raco setup:
make[1]: *** [Makefile:178: install-3m] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-racket-6.12.drv-0/racket-6.12/src/build'
make: *** [Makefile:103: install] Error 2
builder for '/nix/store/hhyc9zmrr9jksdv09zdjiz11d0svw9d4-racket-6.12.drv' failed with exit code 2
error: build of '/nix/store/hhyc9zmrr9jksdv09zdjiz11d0svw9d4-racket-6.12.drv' failed
```
