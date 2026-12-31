From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] vtk: use bundled fast_float
Date: Thu, 31 Dec 2026 01:46:50 +0000
Message-ID: <609675.patch.2798e526b2fd@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/2798e526b2fda0721a00160ada2ca617b53f73a6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the master workaround: fast-float 9.0.2 is incompatible with the version checked by VTK.
---
 pkgs/by-name/vt/vtk/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix
index cae22251aff4..b05ef5bc9877 100644
--- a/pkgs/by-name/vt/vtk/package.nix
+++ b/pkgs/by-name/vt/vtk/package.nix
@@ -17,7 +17,6 @@
   boost,
   eigen,
   verdict,
-  fast-float,
 
   # common data libraries
   lz4,
@@ -210,7 +209,6 @@ stdenv.mkDerivation (finalAttrs: {
     eigen
     boost
     verdict
-    fast-float
     freetype
     lz4
     xz
@@ -288,6 +286,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # use system packages if possible
     (lib.cmakeBool "VTK_USE_EXTERNAL" true)
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fast_float" false) # required version incompatible
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_vtkpegtl" false) # required version incompatible
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fides" false) # missing in nixpkgs
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
