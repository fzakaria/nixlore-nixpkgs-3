From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-cabal-bounds: GHC 7.8 has only Cabal 1.18
Date: Sat, 28 Jun 2014 14:49:17 +0000
Message-ID: <3110.patch.164c578c96e4@nixpkgs.nixlore.dev>
In-Reply-To: <3110@nixpkgs.nixlore.dev>
References: <3110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3110/commits/164c578c96e4a85408bb9fea2dc54751d8af11c3
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index df905155b22c..db9d4c30002b 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2779,9 +2779,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   cabalDelete = callPackage ../development/tools/haskell/cabal-delete {};
 
   cabalBounds = callPackage ../development/tools/haskell/cabal-bounds {
-    Cabal = if pkgs.stdenv.lib.versionOlder "7.7" ghc.version
-              then null
-              else self.Cabal_1_20_0_1;
+    Cabal = self.Cabal_1_20_0_1;
     cabalLenses = self.cabalLenses.override {
       Cabal = self.Cabal_1_20_0_1;
     };
