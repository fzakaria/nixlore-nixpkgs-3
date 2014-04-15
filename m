From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages_ghc782, Darwin and dynamic linking
Date: Tue, 15 Apr 2014 13:41:10 +0000
Message-ID: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to work with a simple haskell package using GHC 7.8.2:
```
{ haskellPackages, cabal ? haskellPackages.cabal }:

with haskellPackages;

cabal.mkDerivation (self: {
  pname = "test";
  version = "0.1.0.0";
  isExecutable = true;
  src = ./.;
  buildDepends = [
    mtl transformers
  ];
})
```
[output of](https://gist.github.com/1aa98898300afb632050) `nix-shell --arg haskellPackages 'with import <nixpkgs> {}; haskellPackages_ghc782`

weirdly, the package to be built was `/nix/store/83h1cpkpy1bmpy3c1xd8s0ylv9izlw5p-haskell-mtl-ghc7.8.2-2.1.3.1-shared.drv`, but ld tried to reference another one: `ld: unknown option: -rpath=/nix/store/lr82z8ippadq0ngh14sj0c86smyvp8wj-haskell-mtl-ghc7.8.2-2.1.3.1-shared/lib/ghc-7.8.2/mtl-2.1.3.1`

i tried setting `enableSharedLibraries` to false, but got an error related to haddock misuse.
looks like this is some sort of a chain of cascading GHC 7.8.2-related failures. are there any leads on the causes of this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2280
