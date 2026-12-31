From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] opencv4: fix viz build with VTK >= 9.6
Date: Thu, 31 Dec 2026 01:46:48 +0000
Message-ID: <609675.patch.458d43feccd2@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/458d43feccd2d961b775211ea8f25181edbb5074
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014648.OWIfiGV9qOV1fc_x4XNJqPXhUtkCv8Tw8AOYPLmmZ8M@z>

VTK 9.6 no longer includes <iostream> or exposes unqualified cout and endl. Include <iostream> and qualify the stream output in opencv_contrib viz.
---
 pkgs/development/libraries/opencv/4.x.nix     |  3 ++
 .../libraries/opencv/viz-vtk-9.6.patch        | 28 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/opencv/viz-vtk-9.6.patch

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 7c3ad280f9a3..fffb61f602fa 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -313,6 +313,9 @@ effectiveStdenv.mkDerivation {
   ]
   ++ optionals enableCuda [
     ./cuda_opt_flow.patch
+  ]
+  ++ optionals (enableVtk && buildContrib) [
+    ./viz-vtk-9.6.patch
   ];
 
   postPatch =
diff --git a/pkgs/development/libraries/opencv/viz-vtk-9.6.patch b/pkgs/development/libraries/opencv/viz-vtk-9.6.patch
new file mode 100644
index 000000000000..b8b19d509cae
--- /dev/null
+++ b/pkgs/development/libraries/opencv/viz-vtk-9.6.patch
@@ -0,0 +1,28 @@
+--- a/opencv_contrib/viz/src/vtk/vtkVizInteractorStyle.cpp
++++ b/opencv_contrib/viz/src/vtk/vtkVizInteractorStyle.cpp
+@@ -44,6 +44,7 @@
+ //M*/
+ 
+ #include "../precomp.hpp"
++#include <iostream>
+ 
+ namespace cv { namespace viz
+ {
+@@ -96,7 +97,7 @@
+     snapshot_writer->SetFileName(file.c_str());
+     snapshot_writer->Write();
+ 
+-    cout << "Screenshot successfully captured (" << file.c_str() << ")" << endl;
++    std::cout << "Screenshot successfully captured (" << file.c_str() << ")" << std::endl;
+ }
+ 
+ //////////////////////////////////////////////////////////////////////////////////////////////
+@@ -118,7 +119,7 @@
+     exporter->SetInput(Interactor->GetRenderWindow());
+     exporter->Write();
+ 
+-    cout << "Scene successfully exported (" << file.c_str() << ")" << endl;
++    std::cout << "Scene successfully exported (" << file.c_str() << ")" << std::endl;
+ }
+ 
+ void cv::viz::vtkVizInteractorStyle::exportScene()
