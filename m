From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't build happy or alex with GHCJS
Date: Wed, 08 Apr 2015 12:08:41 +0000
Message-ID: <7264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7264
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell packages like `pretty-show` or `language-python` need `happy` or `alex` as build tools and therefor list them in `buildTools`. When building these packages using GHCJS, nix tries to build `happy` or `alex` using GHCJS which fails. I currently override the packages to always use a happy or alex compiled with GHC. This is my override function:
``` nix
pkgs : {
  overrides = self: super:
    with (import <nixpkgs/pkgs/development/haskell-modules/lib.nix> {inherit pkgs;});
    let adaptBuildTools = drv: f: overrideCabal drv (drv: { buildTools = f drv.buildTools; });
    in {

    # Overrides
    "pretty-show"     = adaptBuildTools super.pretty-show     (_buildTools: [pkgs.haskellngPackages.happy]);
    "language-python" = adaptBuildTools super.language-python (_buildTools: [pkgs.haskellngPackages.happy
                                                                             pkgs.haskellngPackages.alex]);
  };
}
```
It would be nicer if `happy` and `alex` (and other Haskell-based build tools) will always be build using GHC.

@peti any idea how to best accomplish this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7264
