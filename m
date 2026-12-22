From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] dolfinx: use C++ basix
Date: Tue, 22 Dec 2026 14:24:34 +0000
Message-ID: <605994.patch.f1f47a97d5c0@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/f1f47a97d5c0f45fed47cc68c8c5b3be9f99a328
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142434.OFgB-zjtn4rLPN_E8iOvK14cd385OKraWZatCamUlCQ@z>

Depend on the C++ basix package instead of python3Packages.fenics-basix,
disable the Python hint used to locate Basix, and make the pkg-config
test resolve Requires with --exists and --cflags --libs.
---
 pkgs/by-name/do/dolfinx/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 46c6550228c2..b4459d7ed476 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -12,8 +12,9 @@
   kahip,
   adios2,
   python3Packages,
+  basix,
   catch2_3,
-  testers,
+  runCommand,
   withParmetis ? false,
 }:
 let
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     dolfinxPackages.hdf5
     dolfinxPackages.slepc
     dolfinxPackages.adios2
-    python3Packages.fenics-basix
+    basix
     python3Packages.fenics-ffcx
   ];
 
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "DOLFINX_ENABLE_ADIOS2" "ON")
+    # Find the installed C++ Basix instead of the Python module's directory.
+    (lib.cmakeBool "DOLFINX_BASIX_PYTHON" false)
     (lib.cmakeFeature "DOLFINX_ENABLE_HDF5" "ON")
     (lib.cmakeFeature "DOLFINX_ENABLE_PETSC" "ON")
     (lib.cmakeFeature "DOLFINX_ENABLE_PARMETIS" (if withParmetis then "ON" else "OFF"))
@@ -77,9 +80,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
+    # Unlike hasPkgConfigModules, also resolve Requires via --exists and --cflags --libs.
+    pkg-config =
+      runCommand "${finalAttrs.pname}-pkg-config-test"
+        {
+          nativeBuildInputs = [ pkg-config ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          pkg-config --exists dolfinx
+          pkg-config --cflags --libs dolfinx
+          touch $out
+        '';
     unittests = stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-unittests";
       inherit (finalAttrs) version src;
