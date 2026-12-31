From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] gdcm: fix build with VTK 9.7
Date: Thu, 31 Dec 2026 01:46:35 +0000
Message-ID: <609675.patch.a49e54990d17@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/a49e54990d1724d3b546b06a3cb1518e600fa1ee
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014635.K86D85Rxp-5lERmetwcwqD7aIsSiHCF76jPxmx_sm1Q@z>

vtkScalarsToColors::UseMagnitude was removed in VTK 9.7. It was always 0 since VTK 9.5, and the guarded branch only held assert(0).
---
 pkgs/by-name/gd/gdcm/package.nix   |  6 +++++-
 pkgs/by-name/gd/gdcm/vtk-9.7.patch | 32 ++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gd/gdcm/vtk-9.7.patch

diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
index f65477491039..61536bf4e939 100644
--- a/pkgs/by-name/gd/gdcm/package.nix
+++ b/pkgs/by-name/gd/gdcm/package.nix
@@ -30,8 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cRMou+b+kA++ZFEKK1aX6ihfs9HH6iHU0NPbaDzrZoo=";
   };
 
+  patches = [
+    # vtkScalarsToColors::UseMagnitude was removed in VTK 9.7
+    ./vtk-9.7.patch
+  ]
   # Only the Python wrapping uses these files; keeping the patch conditional avoids rebuilding C++ gdcm
-  patches = lib.optionals enablePython [
+  ++ lib.optionals enablePython [
     # Fix Python bindings with SWIG >= 4.5, which dropped the Python 2 compat macros
     # https://github.com/malaterre/GDCM/pull/232
     (fetchpatch2 {
diff --git a/pkgs/by-name/gd/gdcm/vtk-9.7.patch b/pkgs/by-name/gd/gdcm/vtk-9.7.patch
new file mode 100644
index 000000000000..0cbdd04dbdd6
--- /dev/null
+++ b/pkgs/by-name/gd/gdcm/vtk-9.7.patch
@@ -0,0 +1,32 @@
+Drop dead UseMagnitude branch removed in VTK 9.7
+
+vtkScalarsToColors::UseMagnitude was deprecated in VTK 9.5 (always 0) and
+removed in VTK 9.7. The branch only contained assert(0).
+Same approach as MacPorts 5157eccf66f6.
+
+--- a/Utilities/VTK/vtkLookupTable16.cxx
++++ b/Utilities/VTK/vtkLookupTable16.cxx
+@@ -381,23 +381,6 @@
+                                              int inputIncrement,
+                                              int outputFormat)
+ {
+-  if (this->UseMagnitude && inputIncrement > 1)
+-    {
+-assert(0);
+-//    switch (inputDataType)
+-//      {
+-//      vtkTemplateMacro(
+-//        vtkLookupTableMapMag(this,static_cast<VTK_TT*>(input),(unsigned short*)output,
+-//                             numberOfValues,inputIncrement,outputFormat);
+-//        return
+-//        );
+-//      case VTK_BIT:
+-//        vtkErrorMacro("Cannot comput magnitude of bit array.");
+-//        break;
+-//      default:
+-//        vtkErrorMacro(<< "MapImageThroughTable: Unknown input ScalarType");
+-//      }
+-    }
+ 
+   switch (inputDataType)
+     {
