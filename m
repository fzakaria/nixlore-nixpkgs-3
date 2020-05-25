From: "Lila" <lila91142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] haskell: Fix developPackage to work with extend
Date: Mon, 25 May 2020 00:27:19 +0000
Message-ID: <88841.patch.e44c54e0f3ad@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841/commits/e44c54e0f3ada6c8845cc46aef1860f03ac2981a
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously developPackage would ignore extends, because extensible-self
would still refer to the unextended package set even after an extend,
i.e.:

(haskellPackages.extend f).developPackage = haskellPackages.developPackage

This fixes this by using extend on self.__unfix__ instead of using
extensible-self. Since extensible-self wasn't otherwise used it was
removed.
---
 pkgs/development/haskell-modules/default.nix  | 20 +++++++++----------
 .../haskell-modules/make-package-set.nix      | 18 ++++++++---------
 2 files changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index a4f0399cf3c6..4c4d9c29f99a 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -16,21 +16,19 @@ let
 
   haskellPackages = pkgs.callPackage makePackageSet {
     package-set = initialPackages;
-    inherit stdenv haskellLib ghc buildHaskellPackages extensible-self all-cabal-hashes;
+    inherit stdenv haskellLib ghc buildHaskellPackages all-cabal-hashes;
   };
 
   commonConfiguration = configurationCommon { inherit pkgs haskellLib; };
   nixConfiguration = configurationNix { inherit pkgs haskellLib; };
 
-  extensible-self = makeExtensible
-    (extends overrides
-      (extends packageSetConfig
-        (extends compilerConfig
-          (extends commonConfiguration
-            (extends nixConfiguration
-              (extends nonHackagePackages
-                haskellPackages))))));
-
 in
 
-  extensible-self
+  makeExtensible
+   (extends overrides
+     (extends packageSetConfig
+       (extends compilerConfig
+         (extends commonConfiguration
+           (extends nixConfiguration
+             (extends nonHackagePackages
+               haskellPackages))))))
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 1418cfef0574..d13eef0208e0 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -25,10 +25,6 @@
 , # A function that takes `{ pkgs, stdenv, callPackage }` as the first arg and
   # `self` as second, and returns a set of haskell packages
   package-set
-
-, # The final, fully overriden package set usable with the nixpkgs fixpoint
-  # overriding functionality
-  extensible-self
 }:
 
 # return value: a function from self to the package set
@@ -235,12 +231,14 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
       , overrides ? self: super: {}
       , modifier ? drv: drv
       , returnShellEnv ? pkgs.lib.inNixShell }:
-      let drv =
-        (extensible-self.extend
-           (pkgs.lib.composeExtensions
-              (self.packageSourceOverrides source-overrides)
-              overrides))
-        .callCabal2nix name root {};
+      let
+        extendFix' = f: fixed: fix' (extends f fixed.__unfix__);
+        drv = (extendFix'
+                 (pkgs.lib.composeExtensions
+                    (self.packageSourceOverrides source-overrides)
+                    overrides)
+                 self)
+              .callCabal2nix name root {};
       in if returnShellEnv then (modifier drv).env else modifier drv;
 
     ghcWithPackages = selectFrom: withPackages (selectFrom self);
