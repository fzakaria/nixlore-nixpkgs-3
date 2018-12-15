From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] haskell-packages: Add `dwarf` compiler attribute set
Date: Sat, 15 Dec 2018 18:27:55 +0000
Message-ID: <52255.patch.5c1b30651226@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/5c1b306512268d54132d83ff7dc0aac64a7f9536
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b9b538764460..ee8f6eb2143c 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1,5 +1,6 @@
 { buildPackages, pkgs
 , newScope
+, stdenv
 }:
 
 let
@@ -21,10 +22,25 @@ let
     "ghc844"
   ];
 
+  dwarfExcludes = [
+    # GHC 8.2.2 can't be built with DWARF support due to
+    # https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447611164
+    "ghc822"
+    # At the time of writing, ghcHEAD's version is too old
+    # (ghc-8.5.20180118) and thus suffers from the same problem as
+    # https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447611164.
+    # We can remove this as soon as we have one of the 8.8 series.
+    "ghcHEAD"
+  ];
+
   integerSimpleGhcNames = pkgs.lib.filter
     (name: ! builtins.elem name integerSimpleExcludes)
     normalGhcCompilers;
 
+  dwarfGhcNames = pkgs.lib.filter
+    (name: ! builtins.elem name dwarfExcludes)
+    normalGhcCompilers;
+
   haskellLib = import ../development/haskell-modules/lib.nix {
     inherit (pkgs) lib;
     inherit pkgs;
@@ -112,6 +128,15 @@ in {
     integer-simple = pkgs.recurseIntoAttrs (pkgs.lib.genAttrs
       integerSimpleGhcNames
       (name: compiler."${name}".override { enableIntegerSimple = true; }));
+
+    # The dwarf attribute set contains all the GHC compilers
+    # built with DWARF support.
+    # We don't do it on Darwin because that doesn't have the required
+    # elfutils.
+    dwarf = if stdenv.isDarwin then {} else
+      pkgs.recurseIntoAttrs (pkgs.lib.genAttrs
+        dwarfGhcNames
+        (name: compiler."${name}".override { enableDwarf = true; }));
   };
 
   # Default overrides that are applied to all package sets.
