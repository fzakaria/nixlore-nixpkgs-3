From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 21:24:48 +0000
Message-ID: <41411.c394192598@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394192598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=ed4edd84-d440-45d9-b1b0-829f55ddd1e5)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
    |
371 | #define GET_LARGE_BITMAP(info) ((StgLargeBitmap*) (((StgWord) ((info)+1)) \
    |                                 ^
#define GET_LARGE_BITMAP(info) ((StgLargeBitmap*) (((StgWord) ((info)+1)) \
                                ^
building of '/nix/store/amip5rqcnqq2852injic117j8w3qilbw-ghc-api-ghcjs-8.2.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gkq8bxrqcdxq5gnqg44g9l4q2l1w9q00-haddock-api-ghcjs-2.18.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/piym2dhnpnag1k6wzwa97gbpjmj8i7dw-ghcjs-8.2.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xnck5gmwfhd5w6cplhahnllx9ayh8xb7-ghcjs-8.2.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xnck5gmwfhd5w6cplhahnllx9ayh8xb7-ghcjs-8.2.0.1.drv' failed
```
