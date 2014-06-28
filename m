From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-cabal-bounds: update Cabal version
Date: Sat, 28 Jun 2014 14:49:16 +0000
Message-ID: <3110.patch.4c2a206d537c@nixpkgs.nixlore.dev>
In-Reply-To: <3110@nixpkgs.nixlore.dev>
References: <3110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3110/commits/4c2a206d537ccdcdcdf69b97f11ad9fd0a39469f
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 4441a85b1998..df905155b22c 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2781,7 +2781,10 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   cabalBounds = callPackage ../development/tools/haskell/cabal-bounds {
     Cabal = if pkgs.stdenv.lib.versionOlder "7.7" ghc.version
               then null
-              else self.Cabal_1_18_1_3;
+              else self.Cabal_1_20_0_1;
+    cabalLenses = self.cabalLenses.override {
+      Cabal = self.Cabal_1_20_0_1;
+    };
   };
 
   cabalMeta = callPackage ../development/tools/haskell/cabal-meta {};
