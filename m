From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/68] ghcjs: don't use extension to set Cabal
Date: Thu, 25 Dec 2014 03:06:29 +0000
Message-ID: <5463.patch.a8d78dffb0c0@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/a8d78dffb0c0f7d4eaca2b3d3f3478ceffa485f1
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 4 ----
 pkgs/top-level/haskell-packages.nix | 3 ++-
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index be464a3d20eb..369f52854dc2 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -247,10 +247,6 @@
   packages_ghcjs =
     let parent = packages_ghc784.override {
           extension = self: super: {
-            ghcjs = super.ghcjs.override {
-              Cabal = packages_ghc784.Cabal_1_22_0_0;
-              cabalInstall = packages_ghc784.cabalInstall_1_22_0_0;
-            };
             haddock = super.haddock.override {
               Cabal = null;
             };
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 5a47a16028eb..b1ea0b08bc32 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -938,7 +938,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   ghcid = callPackage ../development/tools/haskell/ghcid {};
 
   ghcjs = callPackage ../development/tools/haskell/ghcjs {
-    Cabal = self.Cabal_1_18_1_3;
+    Cabal = self.Cabal_1_22_0_0;
+    cabalInstall = self.cabalInstall_1_22_0_0;
   };
 
   ghcjsDom = callPackage ../development/libraries/haskell/ghcjs-dom {};
