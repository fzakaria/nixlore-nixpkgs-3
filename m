From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 18:06:17 +0000
Message-ID: <41411.c394180079@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394180079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=5fe4eac3-c543-492d-b71e-94d3c69cc020)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghcjs

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compiler.ghcjs' because:
error: while evaluating the attribute 'ghcjs82' at /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/pkgs/top-level/haskell-packages.nix:97:5:
while evaluating 'callPackageWith' at /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix:113:35, called from /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/pkgs/top-level/haskell-packages.nix:97:15:
while evaluating 'makeOverridable' at /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix:72:24, called from /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/lib/customisation.nix:117:8:
undefined variable 'gcc' at /var/lib/gc-of-borg/nix-test-rs-17/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-17/pkgs/development/compilers/ghcjs-ng/default.nix:70:7

```
