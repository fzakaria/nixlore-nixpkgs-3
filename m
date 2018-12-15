From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskell-packages: Refactor: Make whitelist for normal compilers.
Date: Sat, 15 Dec 2018 18:27:54 +0000
Message-ID: <52255.patch.437ec22dadd0@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/437ec22dadd03e7fa5278b37fae6a6f18590ffe7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows adding more package sets like `integer-simple` without
quadratic explosion of exclusion lists (because each added package
set would have to be added to each other's exclusion list).
---
 pkgs/top-level/haskell-packages.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ccb9a48854c2..b9b538764460 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3,19 +3,27 @@
 }:
 
 let
+  # These are attributes in compiler for which we can build special
+  # ghc variants like integer-simple, DWARF etc.
+  # The entries in here must only have 1 level (they cannot be package
+  # sets like e.g. `integer-simple`).
+  normalGhcCompilers = [
+    "ghc822"
+    "ghc844"
+    "ghc861"
+    "ghc862"
+    "ghc863"
+    "ghcHEAD"
+  ];
+
   # These are attributes in compiler and packages that don't support integer-simple.
   integerSimpleExcludes = [
-    "ghc822Binary"
     "ghc844"
-    "ghcjs"
-    "ghcjs82"
-    "ghcjs84"
-    "integer-simple"
   ];
 
   integerSimpleGhcNames = pkgs.lib.filter
     (name: ! builtins.elem name integerSimpleExcludes)
-    (pkgs.lib.attrNames compiler);
+    normalGhcCompilers;
 
   haskellLib = import ../development/haskell-modules/lib.nix {
     inherit (pkgs) lib;
@@ -78,6 +86,8 @@ in {
       buildLlvmPackages = buildPackages.llvmPackages_6;
       llvmPackages = pkgs.llvmPackages_6;
     };
+    # When adding a new compiler here, don't forget to update
+    # normalGhcCompilers.
     ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
       bootPkgs = packages.ghc822Binary;
       inherit (buildPackages.python3Packages) sphinx;
