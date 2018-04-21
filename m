From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: haskell: allow overriding all package sets at once
Date: Sat, 21 Apr 2018 17:59:40 +0000
Message-ID: <39309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39309
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @peti

###### Motivation for this change

I often have a bunch of overrides for local Haskell packages that I want to apply to all, or at least a bunch of, package sets at once. For example today I worked on `inline-c` and had to write the following `default.nix` in the `inline-c` repo:
```nix
{ nixpkgs ? import <nixpkgs> }:
let
  overlay = final : previous :
    let
      haskellOverrides = {
        overrides = self : super : with final.haskell.lib;
          let
            localHsPkg = name :
              let
                src = ./. + "/${name}";
                spec = super.haskellSrc2nix {
                  inherit name;
                  src = src + "/${name}.cabal";
                };
                drv = super.callPackage spec {};
              in overrideCabal drv (_drv: { inherit src; });
          in {
            inline-c     = localHsPkg "inline-c";
            inline-c-cpp = localHsPkg "inline-c-cpp";
          };
      };
    in {
      haskellPackages = previous.haskellPackages.override haskellOverrides;
      haskell = previous.haskell // {
        packages = previous.haskell.packages // {
          ghc822 = previous.haskell.packages.ghc822.override haskellOverrides;
          ghc841 = previous.haskell.packages.ghc841.override haskellOverrides;
          ghc842 = previous.haskell.packages.ghc842.override haskellOverrides;
        };
      };
    };
in nixpkgs { overlays = [ overlay ]; }
```
With the proposed change the last part can be simplified to:
```nix
{
  haskell = previous.haskell // {
    overrides = haskellOverrides;
  };
}
```
which will override all compiler-specific package sets using `haskellOverrides`.

An alternative design could be to make `overrides` an argument of `<nixpkgs/pkgs/top-level/haskell-packages.nix>` so that we can override `haskell` as follows:
```nix
{
  haskell = previous.haskell.override {
    overrides = haskellOverrides;
  };
}
```
I choose the former because it looks a bit simpler.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39309
base-commit: b25c04d1581068b1d6ab5c92183e02f31b6d5fb8
