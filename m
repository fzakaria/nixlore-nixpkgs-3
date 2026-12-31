From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] opencascade-occt: fix VTK build with X11 AllValues macro
Date: Thu, 31 Dec 2026 01:46:46 +0000
Message-ID: <609675.patch.3772bd95d7ac@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/3772bd95d7ac7a4b30848f80636a690f19abd2d7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014646.xRpgWTlq9Gj75u_GLYLrKRsWFFBlStNd82pS6MgZt30@z>

Undefine the AllValues macro from X11/Xutil.h before including VTK headers, as IVtkDraw_Interactor.cxx already does.
---
 pkgs/by-name/op/opencascade-occt/package.nix       |  4 ++++
 .../op/opencascade-occt/vtk-allvalues.patch        | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/op/opencascade-occt/vtk-allvalues.patch

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index a2a4ae82cf3c..bfbdf60f1b00 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
       hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
     })
+  ]
+  ++ lib.optionals withVtk [
+    # X11/Xutil.h's AllValues macro conflicts with VTK headers
+    ./vtk-allvalues.patch
   ];
 
   # Exclude TKIVtkDraw toolkits cause VTK has no glx support on darwin
diff --git a/pkgs/by-name/op/opencascade-occt/vtk-allvalues.patch b/pkgs/by-name/op/opencascade-occt/vtk-allvalues.patch
new file mode 100644
index 000000000000..447571becf32
--- /dev/null
+++ b/pkgs/by-name/op/opencascade-occt/vtk-allvalues.patch
@@ -0,0 +1,14 @@
+--- a/src/IVtkDraw/IVtkDraw_Interactor.hxx
++++ b/src/IVtkDraw/IVtkDraw_Interactor.hxx
+@@ -27,6 +27,11 @@
+   #include <X11/Xlib.h>
+   #include <X11/Xutil.h>
+   #include <tcl.h>
++#endif
++
++// X11/Xutil.h defines AllValues, which conflicts with VTK.
++#ifdef AllValues
++  #undef AllValues
+ #endif
+ 
+ // prevent disabling some MSVC warning messages by VTK headers
