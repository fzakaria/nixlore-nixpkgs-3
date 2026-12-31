From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] vtk: split dev output
Date: Thu, 31 Dec 2026 01:46:30 +0000
Message-ID: <609675.patch.458e820358f9@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/458e820358f90c669f991bec385185f4960b282a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014630.mauinltkhy38LjUOmtO9zJN_hv36NwRv9dR08-hC1AU@z>

Port of https://github.com/NixOS/nixpkgs/pull/568868 (by mikepurvis)
to pkgs/by-name/vt/vtk/package.nix.
---
 pkgs/by-name/vt/vtk/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix
index 89e79f669119..2756177af174 100644
--- a/pkgs/by-name/vt/vtk/package.nix
+++ b/pkgs/by-name/vt/vtk/package.nix
@@ -151,6 +151,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "  patches/99/FindHDF5.cmake" ""
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -308,13 +313,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "vtk" ];
 
+  # Absolute install path doesn't work for VTK's CMake files, so split it after.
+  # Now vtk-prefix.cmake resolves to dev output (other CMake, includes), and the
+  # fixups below repoint the library references to absolute paths.
+  postInstall = ''
+    moveToOutput lib/vtk "$dev"
+  '';
+
   dontWrapQtApps = true;
 
   postFixup =
-    # Remove thirdparty find module that have been provided in nixpkgs.
+    # Remove thirdparty find modules from VTK in favor of the nixpkgs-supplied ones.
+    ''
+      rm -rf $dev/lib/cmake/vtk/patches
+      rm $dev/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
     ''
-      rm -rf $out/lib/cmake/vtk/patches
-      rm $out/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
+    # Libraries are in out, no longer relative to the CMake module prefix.
+    + ''
+      substituteInPlace $dev/lib/cmake/vtk/*-targets-*.cmake \
+        --replace-fail "\''${_IMPORT_PREFIX}/lib/" "$out/lib/" \
+        --replace-fail "\''${_IMPORT_PREFIX}/bin/" "$out/bin/"
     ''
     # libvtkglad.so will find and load libGL.so at runtime.
     + lib.optionalString stdenv.hostPlatform.isLinux ''
