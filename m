From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] opencascade-occt: fix VTK 9.7 X11 Status macro conflict
Date: Thu, 31 Dec 2026 01:46:47 +0000
Message-ID: <609675.patch.ace18ecaf5ac@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/ace18ecaf5ac4630512f5f984e37e8e53fee4294
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014647.WS6gvK8jSu53zaSohsFjIhJxUrGvkQv8gkrPswXgcT0@z>

IVtkDraw_Interactor.cxx undefines the X11 Status macro, but VTK 9.7 vtkX11Functions.h uses it. Preload the VTK base headers and restore the macro only while including vtkX11Functions.h.

VTK MR !14339 (https://gitlab.kitware.com/vtk/vtk/-/merge_requests/14339) is open upstream for the Status problem. See also https://gitlab.kitware.com/vtk/vtk/-/issues/20220.
---
 pkgs/by-name/op/opencascade-occt/package.nix  |  2 ++
 .../op/opencascade-occt/vtk-status.patch      | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/op/opencascade-occt/vtk-status.patch

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index bfbdf60f1b00..c6ad11e4bca4 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withVtk [
     # X11/Xutil.h's AllValues macro conflicts with VTK headers
     ./vtk-allvalues.patch
+    # OCCT undefines X11 Status, but VTK 9.7 vtkX11Functions.h still uses it
+    ./vtk-status.patch
   ];
 
   # Exclude TKIVtkDraw toolkits cause VTK has no glx support on darwin
diff --git a/pkgs/by-name/op/opencascade-occt/vtk-status.patch b/pkgs/by-name/op/opencascade-occt/vtk-status.patch
new file mode 100644
index 000000000000..2d0dd9fb44fc
--- /dev/null
+++ b/pkgs/by-name/op/opencascade-occt/vtk-status.patch
@@ -0,0 +1,19 @@
+--- a/src/IVtkDraw/IVtkDraw_Interactor.cxx
++++ b/src/IVtkDraw/IVtkDraw_Interactor.cxx
+@@ -35,6 +35,16 @@
+   #ifdef Success
+     #undef Success
+   #endif
++
++  #include <vtkRenderWindowInteractor.h>
++
++  // VTK 9.7 vtkX11Functions.h uses the X11 Status macro.
++  // Restore it only while including that header.
++  #ifndef Status
++    #define Status int
++  #endif
++  #include <vtkX11Functions.h>
++  #undef Status
+ 
+   #include <vtkXRenderWindowInteractor.h>
+   #include <vtkXOpenGLRenderWindow.h>
