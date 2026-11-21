From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] haskell.compiler.ghc9124: drop
Date: Sat, 21 Nov 2026 12:31:53 +0000
Message-ID: <591265.patch.6f229b97bac2@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6f229b97bac29b1763dbd7acca5ffeccc4b623d4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.12.4.nix |  4 ----
 pkgs/top-level/haskell-packages.nix       | 13 -------------
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.12.4.nix

diff --git a/pkgs/development/compilers/ghc/9.12.4.nix b/pkgs/development/compilers/ghc/9.12.4.nix
deleted file mode 100644
index 284a98e7355f..000000000000
--- a/pkgs/development/compilers/ghc/9.12.4.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.12.4";
-  sha256 = "02d1ee5080acf00e135b93b238f09015b06ff27254cde59669cf57c42c2bee43";
-}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 2fc902cb4a43..199cfaff6026 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -173,14 +173,6 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
-      ghc9124 = callPackage ../development/compilers/ghc/9.12.4.nix {
-        bootPkgs =
-          # No suitable bindist packaged yet
-          bb.packages.ghc9103;
-        inherit (buildPackages.python3Packages) sphinx;
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        inherit buildTargetLlvmPackages llvmPackages;
-      };
       ghc9125 = callPackage ../development/compilers/ghc/9.12.5.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -286,11 +278,6 @@ in
         ghc = bh.compiler.ghc9103;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.10.x.nix { };
       };
-      ghc9124 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc9124;
-        ghc = bh.compiler.ghc9124;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
-      };
       ghc9125 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9125;
         ghc = bh.compiler.ghc9125;
