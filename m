From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/69] top-level: move cross pkgs to overlay
Date: Mon, 02 Jul 2018 21:58:45 +0000
Message-ID: <42887.patch.d665e80450ef@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/d665e80450efcfeed9b245aecb6218cb82e1a24c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 -----
 pkgs/top-level/stage.nix        | 7 +++++++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86b5ee6a8b08..d3d40662053e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31,11 +31,6 @@ with pkgs;
     then pkgsi686Linux.callPackage
     else throw "callPackage_i686 not supported on system '${stdenv.system}'";
 
-  # Useful attribute of systems to cross compile to.
-  pkgsCross = lib.mapAttrs (n: crossSystem:
-              nixpkgsFun { inherit crossSystem; })
-              lib.systems.examples;
-
   # A stdenv capable of building 32-bit binaries.  On x86_64-linux,
   # it uses GCC compiled with multilib support; on i686-linux, it's
   # just the plain stdenv.
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index f9941a1c500d..ecb3541cbb3d 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -117,6 +117,12 @@ let
     lib.optionalAttrs allowCustomOverrides
       ((config.packageOverrides or (super: {})) super);
 
+  # Convenient way to reference cross
+  # Used in aliases for now but should not be used in Nixpkgs.
+  cross = self: super: { pkgsCross = lib.mapAttrs (n: crossSystem:
+                                     nixpkgsFun { inherit crossSystem; })
+                                     lib.systems.examples; };
+
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
@@ -127,6 +133,7 @@ let
     trivialBuilders
     splice
     allPackages
+    cross
     aliases
     configOverrides
   ] ++ overlays ++ [
