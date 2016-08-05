From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithHoogle broken
Date: Fri, 05 Aug 2016 14:44:21 +0000
Message-ID: <17540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17540
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ghcWithHoogle` is broken
### Steps to reproduce

``` nix
# config.nix
{ pkgs }:
{
  packageOverrides = pkgs : rec {
   ghcEnv = pkgs.haskellPackages.ghcWithHoogle
     (haskellPackages: with haskellPackages; [
       cabal-install
  ]);
}
```

```
% nix-env -iA nixpkgs.ghcEnv
installing ‘ghc-8.0.1’
these derivations will be built:
  /nix/store/vjn2v8wyys96q79kiwqpnn3kfi8rbl99-hoogle-local-0.1.drv
  /nix/store/mr802xsik73jizc4nbb9357985b8jkzz-ghc-8.0.1.drv
building path(s) ‘/nix/store/qwfycvpw1h31fv7yl48kwvpqsw0fdzxz-hoogle-local-0.1’
building
importing builtin packages
Error, database does not exist (run 'hoogle generate' first)
    Filename: /nix/store/amyx4gmgdj5q8zvrnidkdlnag4hs1za4-ghc-8.0.1-doc/share/doc/ghc/html/libraries/Cabal-1.24.0.0
builder for ‘/nix/store/vjn2v8wyys96q79kiwqpnn3kfi8rbl99-hoogle-local-0.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mr802xsik73jizc4nbb9357985b8jkzz-ghc-8.0.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mr802xsik73jizc4nbb9357985b8jkzz-ghc-8.0.1.drv’ failed
```
## Technical details
- System: OSX, Linux
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git (382303310754e85a61eecbee4e3470abcce441ec)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17540
