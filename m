From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] all-packages.nix: introduce and use `recurseIntoAttrsMaybe`
Date: Fri, 31 Aug 2018 04:18:40 +0000
Message-ID: <45841.patch.123362faaaf1@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841/commits/123362faaaf1e54faaee0642de64032d85cdff73
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides a controlled way to recurse into package subsets with
`config.recurseIntoAttrs`.
---
 pkgs/top-level/all-packages.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1836d92b54c0..0cfe558acad0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -51,6 +51,11 @@ with pkgs;
   # inside the set for derivations.
   recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
 
+  # Similarly to the above, but optional.
+  recurseIntoAttrsMaybe = name: let
+    allow = e: lib.elem e (config.recurseIntoAttrs or []);
+  in if allow "all" || allow name then recurseIntoAttrs else (attrs: attrs);
+
   # for documentation purposes
   dontRecurseIntoAttrs = x: x;
 
@@ -3702,7 +3707,7 @@ with pkgs;
     nodejs = pkgs.nodejs-6_x;
   });
 
-  nodePackages = nodePackages_8_x;
+  nodePackages = recurseIntoAttrsMaybe "nodePackages" nodePackages_8_x;
 
   npm2nix = nodePackages.npm2nix;
 
@@ -6707,7 +6712,7 @@ with pkgs;
 
   haskell = callPackage ./haskell-packages.nix { };
 
-  haskellPackages = dontRecurseIntoAttrs (haskell.packages.ghc843.override {
+  haskellPackages = recurseIntoAttrsMaybe "haskellPackages" (haskell.packages.ghc843.override {
     overrides = config.haskellPackageOverrides or haskell.packageOverrides;
   });
 
@@ -12765,7 +12770,7 @@ with pkgs;
   };
   quicklispPackagesClisp = dontRecurseIntoAttrs (quicklispPackagesFor (wrapLisp clisp));
   quicklispPackagesSBCL = dontRecurseIntoAttrs (quicklispPackagesFor (wrapLisp sbcl));
-  quicklispPackages = quicklispPackagesSBCL;
+  quicklispPackages = recurseIntoAttrsMaybe "quicklispPackages" quicklispPackagesSBCL;
   quicklispPackages_asdf_3_1 = quicklispPackagesFor
     ((wrapLisp sbcl).override { asdf = asdf_3_1; });
 
@@ -12836,7 +12841,7 @@ with pkgs;
     packages = [];
   };
 
-  rPackages = dontRecurseIntoAttrs (callPackage ../development/r-modules {
+  rPackages = recurseIntoAttrsMaybe "rPackages" (callPackage ../development/r-modules {
     overrides = (config.rPackageOverrides or (p: {})) pkgs;
   });
 
@@ -16189,8 +16194,8 @@ with pkgs;
     cask = callPackage ../applications/editors/emacs-modes/cask { };
   };
 
-  emacs25Packages = dontRecurseIntoAttrs (emacsPackagesFor emacs25 pkgs.emacs25Packages);
-  emacs26Packages = dontRecurseIntoAttrs (emacsPackagesFor emacs26 pkgs.emacs26Packages);
+  emacs25Packages = recurseIntoAttrsMaybe "emacsPackages" (emacsPackagesFor emacs25 pkgs.emacs25Packages);
+  emacs26Packages = recurseIntoAttrsMaybe "emacsPackages" (emacsPackagesFor emacs26 pkgs.emacs26Packages);
 
   emacsPackagesNgFor = emacs: import ./emacs-packages.nix {
     inherit lib newScope stdenv;
@@ -16214,8 +16219,8 @@ with pkgs;
     };
   };
 
-  emacs25PackagesNg = dontRecurseIntoAttrs (emacsPackagesNgFor emacs25);
-  emacs26PackagesNg = dontRecurseIntoAttrs (emacsPackagesNgFor emacs26);
+  emacs25PackagesNg = recurseIntoAttrsMaybe "emacsPackages" (emacsPackagesNgFor emacs25);
+  emacs26PackagesNg = recurseIntoAttrsMaybe "emacsPackages" (emacsPackagesNgFor emacs26);
 
   emacs25WithPackages = emacs25PackagesNg.emacsWithPackages;
   emacs26WithPackages = emacs26PackagesNg.emacsWithPackages;
