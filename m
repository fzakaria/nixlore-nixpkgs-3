From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] qcsxcad: fix build with VTK >= 9.6
Date: Thu, 31 Dec 2026 01:46:44 +0000
Message-ID: <609675.patch.170904fc76a0@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/170904fc76a05a9f6e79eb2df45f8780880873e9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014644.cnhX4tNcE5qBdEIMNAeH8fPJZtkWgpiYAiSjnpNFcPs@z>

VTK 9.6 no longer exposes unqualified cout, cerr and endl. Include <iostream> and qualify these uses.
---
 pkgs/by-name/qc/qcsxcad/package.nix   |   2 +
 pkgs/by-name/qc/qcsxcad/vtk-9.7.patch | 129 ++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcsxcad/vtk-9.7.patch

diff --git a/pkgs/by-name/qc/qcsxcad/package.nix b/pkgs/by-name/qc/qcsxcad/package.nix
index f5f9a9fd08eb..e7da9cdd04bf 100644
--- a/pkgs/by-name/qc/qcsxcad/package.nix
+++ b/pkgs/by-name/qc/qcsxcad/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/thliebig/QCSXCAD/commit/64a4bdc13511690499756e6602076c1e70cf4ee7.patch";
       hash = "sha256-rzVj9YdAJVxhTatTO5MxZJInb1RB0qqmPFAkI2nxpQ0=";
     })
+    # Qualify std::cout/cerr/endl for VTK >= 9.6
+    ./vtk-9.7.patch
   ];
 
   outputs = [
diff --git a/pkgs/by-name/qc/qcsxcad/vtk-9.7.patch b/pkgs/by-name/qc/qcsxcad/vtk-9.7.patch
new file mode 100644
index 000000000000..53f096f78d2f
--- /dev/null
+++ b/pkgs/by-name/qc/qcsxcad/vtk-9.7.patch
@@ -0,0 +1,129 @@
+--- a/QVTKStructure.cpp
++++ b/QVTKStructure.cpp
+@@ -16,6 +16,7 @@
+ */
+ 
+ #include <QFileDialog>
++#include <iostream>
+ 
+ #include "QVTKStructure.h"
+ 
+@@ -280,7 +281,7 @@
+ 		}
+ 	}
+ 	else
+-		cerr << "QVTKStructure::RenderGrid(): Error, unknown grid type!" << endl;
++		std::cerr << "QVTKStructure::RenderGrid(): Error, unknown grid type!" << std::endl;
+ 
+ 	RenderGridDir(0,0);
+ 	RenderGridDir(1,0);
+@@ -325,7 +326,7 @@
+ 		uiQty[n]=CSGrid->GetQtyLines(n);
+ 	if ((int)plane_pos>=uiQty[dir])
+ 	{
+-		cerr << "QVTKStructure::RenderGridDir: requested plane postion is out of range, resetting to max value!" << endl;
++		std::cerr << "QVTKStructure::RenderGridDir: requested plane postion is out of range, resetting to max value!" << std::endl;
+ 		plane_pos = uiQty[dir]-1;
+ 	}
+ 
+@@ -336,7 +337,7 @@
+ 			ActorGridPlane[dir]->Delete();
+ 			gridMapper->Delete();
+ 			ActorGridPlane[dir]=NULL;
+-			cerr << "QVTKStructure::RenderGridDir: Error, rect grid mesh was not created, skipping drawing..." << endl;
++			std::cerr << "QVTKStructure::RenderGridDir: Error, rect grid mesh was not created, skipping drawing..." << std::endl;
+ 			return;
+ 		}
+ 		vtkRectilinearGridGeometryFilter *grid_plane = vtkRectilinearGridGeometryFilter::New();
+@@ -372,7 +373,7 @@
+ 			ActorGridPlane[dir]->Delete();
+ 			gridMapper->Delete();
+ 			ActorGridPlane[dir]=NULL;
+-			cerr << "QVTKStructure::RenderGridDir: Error, structured grid mesh was not created, skipping drawing..." << endl;
++			std::cerr << "QVTKStructure::RenderGridDir: Error, structured grid mesh was not created, skipping drawing..." << std::endl;
+ 			return;
+ 		}
+ 
+@@ -403,7 +404,7 @@
+ 		}
+ 	}
+ 	else
+-		cerr << "QVTKStructure::RenderGrid(): Error, unknown grid type!" << endl;
++		std::cerr << "QVTKStructure::RenderGrid(): Error, unknown grid type!" << std::endl;
+ 
+ 	gridMapper->SetInputConnection(plane->GetOutputPort());
+ 	ActorGridPlane[dir]->SetMapper(gridMapper);
+--- a/VTKPrimitives.cpp
++++ b/VTKPrimitives.cpp
+@@ -16,6 +16,7 @@
+ */
+ 
+ #include "VTKPrimitives.h"
++#include <iostream>
+ #include "vtkRenderer.h"
+ #include "vtkActorCollection.h"
+ 
+@@ -106,7 +107,7 @@
+ 	}
+ 	if (dim==0)
+ 	{
+-		cerr << "VTKPrimitives::AddCube: Warning, can't draw a Point Box... skipping" << endl;
++		std::cerr << "VTKPrimitives::AddCube: Warning, can't draw a Point Box... skipping" << std::endl;
+ 		return;
+ 	}
+ 	if (dim==1)
+@@ -510,7 +511,7 @@
+ 	Source_o->Delete();
+ 	Source_i->Delete();
+ #else
+-	cerr << "VTKPrimitives::AddSphericalShell: Error, spherical shell not supported by this vkt version, you require vtk 5.10 or higher." << endl;
++	std::cerr << "VTKPrimitives::AddSphericalShell: Error, spherical shell not supported by this vkt version, you require vtk 5.10 or higher." << std::endl;
+ #endif
+ }
+ 
+@@ -848,7 +849,7 @@
+ 
+ void VTKPrimitives::WritePolyData2File(const char* filename, double scale)
+ {
+-	cout << "VTKPrimitives::WritePolyData2File: Dump to vtk file: " << filename << " -- Using scale: " << scale << endl;
++	std::cout << "VTKPrimitives::WritePolyData2File: Dump to vtk file: " << filename << " -- Using scale: " << scale << std::endl;
+ 	vtkXMLPolyDataWriter* writer  = vtkXMLPolyDataWriter::New();
+ 	writer->SetFileName(filename);
+ 
+@@ -890,7 +891,7 @@
+ 
+ void VTKPrimitives::WritePolyData2STL(const char* filename, double scale)
+ {
+-	cout << "VTKPrimitives::WritePolyData2STL: Dump to stl file: " << filename << " -- Using scale: " << scale << endl;
++	std::cout << "VTKPrimitives::WritePolyData2STL: Dump to stl file: " << filename << " -- Using scale: " << scale << std::endl;
+ 
+ 	vtkTriangleFilter* filter = vtkTriangleFilter::New();
+ 
+@@ -932,7 +933,7 @@
+ 
+ void VTKPrimitives::WritePolyData2PLY(const char* filename, double scale)
+ {
+-	cout << "VTKPrimitives::WritePolyData2PLY: Dump to ply file: " << filename << " -- Using scale: " << scale << endl;
++	std::cout << "VTKPrimitives::WritePolyData2PLY: Dump to ply file: " << filename << " -- Using scale: " << scale << std::endl;
+ 
+ 	vtkTriangleFilter* filter = vtkTriangleFilter::New();
+ 
+--- a/vtkInteractorStyleRubberBand2DPlane.cpp
++++ b/vtkInteractorStyleRubberBand2DPlane.cpp
+@@ -16,6 +16,7 @@
+ */
+ 
+ #include "vtkInteractorStyleRubberBand2DPlane.h"
++#include <iostream>
+ 
+ #include "vtkCamera.h"
+ #include "vtkCommand.h"
+@@ -56,7 +57,7 @@
+ 				n_dir = n;
+ 		if (n_dir<0)
+ 		{
+-			cerr << __func__ << ": Error, no view in x-, y- or z-direction, skipping panning!";
++			std::cerr << __func__ << ": Error, no view in x-, y- or z-direction, skipping panning!";
+ 			return;
+ 		}
+ 
