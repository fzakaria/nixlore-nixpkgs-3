From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/51] haskell-folds: disable split-objects extension to fix the build with GHC 7.8.3
Date: Sun, 10 Aug 2014 01:44:03 +0000
Message-ID: <3511.patch.298976c8125f@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/298976c8125f6e26b7a8d162e445e1e57bdbd494
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ekmett/folds/issues/7
---
 pkgs/development/libraries/haskell/folds/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/folds/default.nix b/pkgs/development/libraries/haskell/folds/default.nix
index 02f2feb47737..2213d1c7ed93 100644
--- a/pkgs/development/libraries/haskell/folds/default.nix
+++ b/pkgs/development/libraries/haskell/folds/default.nix
@@ -14,13 +14,11 @@ cabal.mkDerivation (self: {
     semigroupoids tagged transformers vector
   ];
   testDepends = [ deepseq doctest filepath hlint mtl semigroups ];
-  doCheck = false;
+  enableSplitObjs = false;
   meta = {
     homepage = "http://github.com/ekmett/folds";
     description = "Beautiful Folding";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
   };
 })
