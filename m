From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce DWARF-enabled Haskell package set
Date: Fri, 14 Dec 2018 04:59:11 +0000
Message-ID: <51987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51987
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While `haskell.lib.enableDWARFDebugging` now exists, in practice it's not very useful since stack unwinding rarely succeeds unless all libraries in the process's image have unwind information. I think what we really want is a whole package set: `haskell.packages.ghc864.withDwarf`.

I thought implementing this would be straightforward; unfortunately it seems I was wrong. My attempt was:
```nix
let
  withDwarf = haskellPackages: haskellPackages.override { 
    overrides = self: super: {
      mkDerivation = xs: pkgs.haskell.lib.enableDWARFDebugging (super.mkDerivation xs);
    };
  };
```
Unfortunately this gives rise to
```
error: anonymous function at /nix/store/4yqnapjyaq2ag9idddvpyvsjy1q0diiy-nixpkgs-18.09.783.299814b385d/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:12:1 called with unexpected argument 'mkDerivation', at /nix/store/4yqnapjyaq2ag9idddvpyvsjy1q0diiy-nixpkgs-18.09.783.299814b385d/nixpkgs/lib/customisation.nix:69:12
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51987
