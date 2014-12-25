From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/68] ghcjs: remove (seemingly) unnecessary tfRandom workaround
Date: Thu, 25 Dec 2014 03:06:30 +0000
Message-ID: <5463.patch.dd28f5ff0a51@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/dd28f5ff0a51cac40d9b5df5aa9d70c9c7ad5e15
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 369f52854dc2..8c6312b18c01 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -336,11 +336,6 @@
         unorderedContainers = self.unorderedContainers_0_2_5_0;
         vector_0_10_11_0 = null;
         vector = self.vector_0_10_11_0;
-
-        # This is necessary because haskell-packages will refuse to generate tfRandom for this version of ghc (0.1.0)
-        #TODO: haskell-packages shouldn't use the ghcjs version as the ghc version
-        tfRandom = self.callPackage ../development/libraries/haskell/tf-random {};
-
 /*
         buildLocalCabalWithArgs = { src, name, args ? {}, cabalDrvArgs ? { jailbreak = true; }, cabal2nix ? packages_ghc784.cabal2nix }: let
           cabalExpr = pkgs.stdenv.mkDerivation ({
