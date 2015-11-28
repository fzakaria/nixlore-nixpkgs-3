From: "Anders Papitto" <anderspapitto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell package sets: add profiled versions
Date: Sat, 28 Nov 2015 06:00:12 +0000
Message-ID: <11315.patch.7f2f9288c74b@nixpkgs.nixlore.dev>
In-Reply-To: <11315@nixpkgs.nixlore.dev>
References: <11315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11315/commits/7f2f9288c74b0be759a9b0199090e5eed43980b6
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/haskell-users-guide.md          | 23 ++---------------------
 pkgs/top-level/haskell-packages.nix |  9 ++++++++-
 2 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/doc/haskell-users-guide.md b/doc/haskell-users-guide.md
index 446f08eb697c..affa3936b9c8 100644
--- a/doc/haskell-users-guide.md
+++ b/doc/haskell-users-guide.md
@@ -472,27 +472,8 @@ or enter an interactive shell environment suitable for building them:
 
 ## How to build with profiling enabled
 
-Every Haskell package set takes a function called `overrides` that you can use
-to manipulate the package as much as you please. One useful application of this
-feature is to replace the default `mkDerivation` function with one that enables
-library profiling for all packages. To accomplish that, add configure the
-following snippet in your `~/.nixpkgs/config.nix` file:
-
-    {
-      packageOverrides = super: let self = super.pkgs; in
-      {
-        profiledHaskellPackages = self.haskellPackages.override {
-          overrides = self: super: {
-            mkDerivation = args: super.mkDerivation (args // {
-              enableLibraryProfiling = true;
-            });
-          };
-        };
-      };
-    }
-
-Then, replace instances of `haskellPackages` in the `cabal2nix`-generated
-`default.nix` or `shell.nix` files with `profiledHaskellPackages`.
+Use the `.profiled` attribute of any haskell package set. For example,
+replace usage of `haskell.packages.ghc7102` by `haskell.packages.ghc7102.profiled`
 
 ## How to override package versions in a compiler-specific package set
 
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b3f050445a43..9c8641fd1ce4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -59,7 +59,14 @@ rec {
 
   };
 
-  packages = {
+  packages = let mkProfiled = self: super: {
+                   mkDerivation = args: super.mkDerivation (args // {
+                     enableLibraryProfiling = true;
+                   });
+                 };
+             in with pkgs.lib.attrsets; mapAttrs (n: v: v // { profiled = v.override { overrides = mkProfiled; }; } ) packagesBase;
+
+  packagesBase = {
 
     # Support for this compiler is broken, because it can't deal with directory-based package databases.
     # ghc6104 = callPackage ../development/haskell-modules { ghc = compiler.ghc6104; };
