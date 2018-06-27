From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.callCabal2nix: accept extraCabal2nixOptions argument
Date: Wed, 27 Jun 2018 15:25:27 +0000
Message-ID: <42658.patch.80549209f68f@nixpkgs.nixlore.dev>
In-Reply-To: <42658@nixpkgs.nixlore.dev>
References: <42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42658/commits/80549209f68f2e0d3961b0751b70dc22f3556ede
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a54967c4e45e..1eda0fbefd42 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -37,7 +37,7 @@ self:
 let
   inherit (stdenv) buildPlatform hostPlatform;
 
-  inherit (stdenv.lib) fix' extends makeOverridable;
+  inherit (stdenv.lib) fix' extends makeOverridable filterAttrs;
   inherit (haskellLib) overrideCabal getHaskellBuildInputs;
 
   mkDerivationImpl = pkgs.callPackage ./generic-builder.nix {
@@ -161,13 +161,15 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
       filter = path: type:
                  pkgs.lib.hasSuffix "${name}.cabal" path ||
                  baseNameOf path == "package.yaml";
-      expr = self.haskellSrc2nix {
+      expr = self.haskellSrc2nix ({
         inherit name;
         src = if pkgs.lib.canCleanSource src
                 then pkgs.lib.cleanSourceWith { inherit src filter; }
               else src;
-      };
-    in overrideCabal (callPackageKeepDeriver expr args) (orig: {
+      } // haskellSrc2nixArgs);
+      callPackageArgs = filterAttrs (name: v: name != "extraCabal2nixOptions") args;
+      haskellSrc2nixArgs = filterAttrs (name: v: name == "extraCabal2nixOptions") args;
+    in overrideCabal (callPackageKeepDeriver expr callPackageArgs) (orig: {
          inherit src;
        });
 
