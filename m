From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabalJs can't find Cabal_1_22_0_0
Date: Fri, 09 Jan 2015 19:02:25 +0000
Message-ID: <5675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have picked transformers as it is the most simple package i could think of to try building with ghcjs. You can find a gist of my default.nix and the output of runing `nix-build --show-trace` bellow

default.nix
```
let
  # Here <git> is just some place on my harddrive where i have cloned nixpkgs.
  pkgs = import <git> {};
  hp = pkgs.haskellPackages;
in hp.cabalJs.mkDerivation (self: {
  pname = "transformers";
  version = "0.4.2.0";
  sha256 = "0a364zfcm17mhpy0c4ms2j88sys4yvgd6071qsgk93la2wjm8mkr";
  noHaddock = self.stdenv.lib.versionOlder self.ghc.version "6.11";
  meta = {
    description = "Concrete functor and monad transformers";
    license = self.stdenv.lib.licenses.bsd3;
    platforms = self.ghc.meta.platforms;
  };
}) 
```
output
```
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘haskell-transformers-ghcjs7.8.4-0.4.2.0-shared’ at "/home/eli/Upstream/nixpkgs/pkgs/build-support/cabal/ghcjs.nix":62:13:
while evaluating the attribute ‘buildInputs’ at "/home/eli/Upstream/nixpkgs/pkgs/build-support/cabal/ghcjs.nix":42:17:
while evaluating anonymous function at "/home/eli/Upstream/nixpkgs/pkgs/build-support/cabal/ghcjs.nix":42:49, called from undefined position:
while evaluating the attribute ‘ghc.parent.Cabal_1_22_0_0’ at "/home/eli/Upstream/nixpkgs/pkgs/development/compilers/ghc/wrapper.nix":84:10:
attribute ‘ghc.parent.Cabal_1_22_0_0’ missing, at "/home/eli/Upstream/nixpkgs/pkgs/build-support/cabal/ghcjs.nix":84:32 
```
Any ideas what could be causing this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5675
