From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] itk: finalAttrs + hasCmakeConfigModules
Date: Mon, 28 Dec 2026 14:40:30 +0000
Message-ID: <608518.patch.e38b1e6a556e@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518/commits/e38b1e6a556e85f38fffcd7a4a61e88404fcc047
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/generic.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index b053eeee5828..76283bb8cc70 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -26,6 +26,7 @@
   patchelf,
   python ? null,
   numpy ? null,
+  testers,
   xz,
   vtk,
   which,
@@ -67,7 +68,7 @@ let
   };
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "itk";
   inherit version;
 
@@ -195,6 +196,14 @@ stdenv.mkDerivation {
       patchelf {} --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" \;
   '';
 
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
   meta = {
     description = "Insight Segmentation and Registration Toolkit";
     homepage = "https://www.itk.org";
@@ -203,5 +212,6 @@ stdenv.mkDerivation {
     # aarch64-linux Python wrapping fails with "error: unknown type name '_Float128'" and similar;
     # compilation runs slowly and times out on Darwin
     platforms = with lib.platforms; if enablePython then [ "x86_64-linux" ] else unix;
+    cmakeConfigModules = [ "ITK" ];
   };
-}
+})
