From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/68] ghcjs: don't use extension for haddock override
Date: Thu, 25 Dec 2014 03:06:33 +0000
Message-ID: <5463.patch.289e33f852d3@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/289e33f852d3fe02018009814850ecc3f158b533
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 11 ++---------
 pkgs/top-level/haskell-packages.nix |  3 +++
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 191ad7ab7636..e1edd50ade91 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -245,15 +245,8 @@
              };
 
   packages_ghcjs =
-    let parent = packages_ghc784.override {
-          extension = self: super: {
-            haddock = super.haddock.override {
-              Cabal = null;
-            };
-          };
-        };
-    in packages {
-      ghc = parent.ghcjs // { inherit parent; };
+    packages {
+      ghc = let parent = packages_ghc784; in parent.ghcjs // { inherit parent; };
       cabalPackage = import ../build-support/cabal/ghcjs.nix;
       ghcWrapperPackage = import ../development/compilers/ghcjs/wrapper.nix;
       prefFun = self : super : super // {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b1ea0b08bc32..41deb8821524 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -940,6 +940,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   ghcjs = callPackage ../development/tools/haskell/ghcjs {
     Cabal = self.Cabal_1_22_0_0;
     cabalInstall = self.cabalInstall_1_22_0_0;
+    haddock = self.haddock.override {
+      Cabal = null;
+    };
   };
 
   ghcjsDom = callPackage ../development/libraries/haskell/ghcjs-dom {};
