From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Modified the VTK build expression to opptionally allow for wrapping Python.
Date: Thu, 09 Oct 2014 07:08:34 +0000
Message-ID: <4430.patch.8de1e7e96207@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/8de1e7e9620790f6e5a662e619350beb87d4696d
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/default.nix   | 32 ++++++++++++++------
 pkgs/development/libraries/vtk/setup-hook.sh |  3 ++
 pkgs/top-level/all-packages.nix              |  4 ++-
 3 files changed, 29 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/vtk/setup-hook.sh

diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
index 9d16edb0f2e7..6e1f5341cc56 100644
--- a/pkgs/development/libraries/vtk/default.nix
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -1,5 +1,11 @@
 { stdenv, fetchurl, cmake, mesa, libX11, xproto, libXt
-, qtLib ? null }:
+, qtLib ? null, tcl ? null, tk ? null, python ? null
+, wrapPython ? false }:
+
+# If we are wrapping Python, we need these packages.
+assert wrapPython -> tcl != null;
+assert wrapPython -> tk != null;
+assert wrapPython -> python != null;
 
 with stdenv.lib;
 
@@ -18,18 +24,26 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ cmake mesa libX11 xproto libXt ]
-    ++ optional (qtLib != null) qtLib;
+    ++ optional (qtLib != null) [ qtLib ]
+    ++ optional (wrapPython == true) [ tcl tk python ];
 
-  # Shared libraries don't work, because of rpath troubles with the current
-  # nixpkgs camke approach. It wants to call a binary at build time, just
-  # built and requiring one of the shared objects.
-  # At least, we use -fPIC for other packages to be able to use this in shared
-  # objects.
-  cmakeFlags = [ "-DCMAKE_C_FLAGS=-fPIC" "-DCMAKE_CXX_FLAGS=-fPIC" ]
-    ++ optional (qtLib != null) [ "-DVTK_USE_QT:BOOL=ON" ];
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ]
+    ++ optional (qtLib != null) [ "-DVTK_USE_QT:BOOL=ON" ]
+    ++ optional (wrapPython == true) [ "-DVTK_WRAP_PYTHON=ON" ];
 
+  # When building, VTK executables are called at various times.
+  preBuild = ''
+    export PATH=$PATH:$TMP/VTK${version}/build/bin
+    export LIBRARY_PATH=$LIBRARY_PATH:$TMP/VTK${version}/build/bin
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$TMP/VTK${version}/build/bin
+  '';
+  
   enableParallelBuilding = true;
 
+  setupHook = ./setup-hook.sh;
+
+  shellHook = "source $out/nix-support/setup-hook";
+
   meta = {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = http://www.vtk.org/;
diff --git a/pkgs/development/libraries/vtk/setup-hook.sh b/pkgs/development/libraries/vtk/setup-hook.sh
new file mode 100644
index 000000000000..6885fa2cb095
--- /dev/null
+++ b/pkgs/development/libraries/vtk/setup-hook.sh
@@ -0,0 +1,3 @@
+export PYTHONPATH=$PYTHONPATH:@out@/lib/python2.7/site-packages/:@out@/lib/vtk-5.10
+export LIBRARY_PATH=$LIBRARY_PATH:@out@/lib/vtk-5.10
+export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:@out@/lib/vtk-5.10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d9e13b7ead0..2c517ac1d61f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6964,8 +6964,10 @@ let
   vrpn = callPackage ../development/libraries/vrpn { };
 
   vtk = callPackage ../development/libraries/vtk { };
-
+  
   vtkWithQt4 = vtk.override { qtLib = qt4; };
+  
+  vtkWithPython = vtk.override { wrapPython = true; };
 
   vxl = callPackage ../development/libraries/vxl {
     libpng = libpng12;
