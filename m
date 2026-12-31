From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] vtk-dicom: fix build with VTK 9.7
Date: Thu, 31 Dec 2026 01:46:40 +0000
Message-ID: <609675.patch.7cc04fc131c2@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/7cc04fc131c2d1aad84c6df22e52e91acb7f90c4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014640.0qMkK3-dTgcxZM5TGbn6UcIERR6vF87GW8GXqGFGJIU@z>

Backport upstream commits 355c27c73f31 (bool vtkAlgorithm::Update()) and
d1e25090f354 (missing <iostream> include).
---
 .../vt/vtk-dicom/add-missing-iostream.patch   |  24 +++
 pkgs/by-name/vt/vtk-dicom/package.nix         |   7 +
 .../vtk-9.7-update-returns-bool.patch         | 137 ++++++++++++++++++
 3 files changed, 168 insertions(+)
 create mode 100644 pkgs/by-name/vt/vtk-dicom/add-missing-iostream.patch
 create mode 100644 pkgs/by-name/vt/vtk-dicom/vtk-9.7-update-returns-bool.patch

diff --git a/pkgs/by-name/vt/vtk-dicom/add-missing-iostream.patch b/pkgs/by-name/vt/vtk-dicom/add-missing-iostream.patch
new file mode 100644
index 000000000000..b57a55e5256e
--- /dev/null
+++ b/pkgs/by-name/vt/vtk-dicom/add-missing-iostream.patch
@@ -0,0 +1,24 @@
+From d1e25090f354542d7bd85c08ee36d8dc22bbbcd8 Mon Sep 17 00:00:00 2001
+From: David Gobbi <david.gobbi@gmail.com>
+Date: Fri, 5 Dec 2025 16:52:48 -0700
+Subject: [PATCH] Add missing iostream include for std::cerr
+
+This was missed when I added iostream for std::cout a couple
+commits ago.
+---
+ Examples/TestDICOMCompiler.cxx | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/Examples/TestDICOMCompiler.cxx b/Examples/TestDICOMCompiler.cxx
+index 53cd37fa..b584fa28 100644
+--- a/Examples/TestDICOMCompiler.cxx
++++ b/Examples/TestDICOMCompiler.cxx
+@@ -22,6 +22,8 @@
+ #include "vtkSmartPointer.h"
+ #include "vtkTypeInt64Array.h"
+ 
++#include <iostream>
++
+ #include <stdio.h>
+ #include <string.h>
+ #include <stdlib.h>
diff --git a/pkgs/by-name/vt/vtk-dicom/package.nix b/pkgs/by-name/vt/vtk-dicom/package.nix
index bee58c198de6..cbcc2e1d8fc0 100644
--- a/pkgs/by-name/vt/vtk-dicom/package.nix
+++ b/pkgs/by-name/vt/vtk-dicom/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1lI2qsV4gymWqjeouEHZ5FRlmlh9vimH7J5rzA+eOds=";
   };
 
+  patches = [
+    # https://github.com/dgobbi/vtk-dicom/commit/d1e25090f354542d7bd85c08ee36d8dc22bbbcd8
+    ./add-missing-iostream.patch
+    # vtkAlgorithm::Update() returns bool since VTK 9.7
+    ./vtk-9.7-update-returns-bool.patch
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
diff --git a/pkgs/by-name/vt/vtk-dicom/vtk-9.7-update-returns-bool.patch b/pkgs/by-name/vt/vtk-dicom/vtk-9.7-update-returns-bool.patch
new file mode 100644
index 000000000000..6bfaa2128241
--- /dev/null
+++ b/pkgs/by-name/vt/vtk-dicom/vtk-9.7-update-returns-bool.patch
@@ -0,0 +1,137 @@
+Allow to build with "bool vtkAlgorithm::Update()"
+
+Backport of upstream commit 355c27c73f314257607e37d863f40e33133016b3,
+adapted to v0.8.17.
+
+diff -ruN a/Source/vtkDICOMAlgorithm.h b/Source/vtkDICOMAlgorithm.h
+--- a/Source/vtkDICOMAlgorithm.h	2026-12-30 10:33:12.229292068 +0800
++++ b/Source/vtkDICOMAlgorithm.h	2026-12-30 10:33:19.073256241 +0800
+@@ -26,6 +26,7 @@
+ 
+ #include "vtkThreadedImageAlgorithm.h"
+ #include "vtkDICOMModule.h" // For export macro
++#include "vtkVersionMacros.h" // For changes to pipeline API
+ #include "vtkDICOMConfig.h" // For configuration details
+ 
+ // Declare VTK classes within VTK's optional namespace
+@@ -66,6 +67,16 @@
+   static vtkInformationDoubleVectorKey *PATIENT_MATRIX();
+   //@}
+ 
++#if (VTK_MAJOR_VERSION == 9 && VTK_MINOR_VERSION > 6) || VTK_MAJOR_VERSION > 9 \
++  || VTK_BUILD_VERSION > 20260111
++#define VTK_DICOM_UPDATE_RETURNS_BOOL
++  //! Typedef to support VTK's new Update return type.
++  typedef bool UpdateReturnType;
++#else
++  //! Typedef to support VTK's old Update return type.
++  typedef void UpdateReturnType;
++#endif
++
+ protected:
+   vtkDICOMAlgorithm();
+   ~vtkDICOMAlgorithm() VTK_DICOM_OVERRIDE;
+diff -ruN a/Source/vtkDICOMDirectory.cxx b/Source/vtkDICOMDirectory.cxx
+--- a/Source/vtkDICOMDirectory.cxx	2026-12-30 10:33:12.229292068 +0800
++++ b/Source/vtkDICOMDirectory.cxx	2026-12-30 10:33:12.241292004 +0800
+@@ -2718,7 +2718,7 @@
+ }
+ 
+ //----------------------------------------------------------------------------
+-void vtkDICOMDirectory::Update(int)
++vtkDICOMAlgorithm::UpdateReturnType vtkDICOMDirectory::Update(int)
+ {
+   this->AbortExecute = 0;
+ 
+@@ -2727,6 +2727,10 @@
+     this->Execute();
+     this->UpdateTime.Modified();
+   }
++
++#ifdef VTK_DICOM_UPDATE_RETURNS_BOOL
++  return (this->ErrorCode == 0);
++#endif
+ }
+ 
+ //----------------------------------------------------------------------------
+diff -ruN a/Source/vtkDICOMDirectory.h b/Source/vtkDICOMDirectory.h
+--- a/Source/vtkDICOMDirectory.h	2026-12-30 10:33:12.229292068 +0800
++++ b/Source/vtkDICOMDirectory.h	2026-12-30 10:33:31.001196883 +0800
+@@ -15,6 +15,7 @@
+ #define vtkDICOMDirectory_h
+ 
+ #include "vtkAlgorithm.h"
++#include "vtkDICOMAlgorithm.h" // For changes to pipeline API
+ #include "vtkDICOMModule.h" // For export macro
+ #include "vtkDICOMConfig.h" // For configuration details
+ #include "vtkDICOMCharacterSet.h" // For character sets
+@@ -132,8 +133,8 @@
+    * This method causes the directory to be read.  It must be called before
+    * any of the Get methods.
+    */
+-  void Update() VTK_DICOM_OVERRIDE { this->Update(0); }
+-  void Update(int) VTK_DICOM_OVERRIDE;
++  vtkDICOMAlgorithm::UpdateReturnType Update() VTK_DICOM_OVERRIDE;
++  vtkDICOMAlgorithm::UpdateReturnType Update(int) VTK_DICOM_OVERRIDE;
+ #if (VTK_MAJOR_VERSION == 7 && VTK_MINOR_VERSION > 0) || VTK_MAJOR_VERSION > 7
+   vtkTypeBool Update(vtkInformation *) VTK_DICOM_OVERRIDE {
+     this->Update(); return 1; }
+@@ -447,4 +448,13 @@
+   static bool CompareInstanceUIDs(const FileInfoPair& p, const char *uid);
+ };
+ 
++inline vtkDICOMAlgorithm::UpdateReturnType vtkDICOMDirectory::Update()
++{
++#ifdef VTK_DICOM_UPDATE_RETURNS_BOOL
++  return this->Update(0);
++#else
++  this->Update(0);
++#endif
++}
++
+ #endif
+diff -ruN a/Source/vtkDICOMReader.cxx b/Source/vtkDICOMReader.cxx
+--- a/Source/vtkDICOMReader.cxx	2026-12-30 10:33:12.233292047 +0800
++++ b/Source/vtkDICOMReader.cxx	2026-12-30 10:33:12.241292004 +0800
+@@ -1910,12 +1910,20 @@
+ }
+ 
+ //----------------------------------------------------------------------------
+-void vtkDICOMReader::Update()
++vtkDICOMAlgorithm::UpdateReturnType vtkDICOMReader::Update()
+ {
+   // if user didn't specify a port, also update the overlay if present
+   this->UpdateOverlayFlag = true;
++#ifdef VTK_DICOM_UPDATE_RETURNS_BOOL
++  bool rval = this->Superclass::Update();
++#else
+   this->Superclass::Update();
++#endif
+   this->UpdateOverlayFlag = false;
++
++#ifdef VTK_DICOM_UPDATE_RETURNS_BOOL
++  return rval;
++#endif
+ }
+ 
+ //----------------------------------------------------------------------------
+diff -ruN a/Source/vtkDICOMReader.h b/Source/vtkDICOMReader.h
+--- a/Source/vtkDICOMReader.h	2026-12-30 10:33:12.233292047 +0800
++++ b/Source/vtkDICOMReader.h	2026-12-30 10:33:19.073256241 +0800
+@@ -23,6 +23,7 @@
+ #define vtkDICOMReader_h
+ 
+ #include "vtkImageReader2.h"
++#include "vtkDICOMAlgorithm.h" // For changes to pipeline API
+ #include "vtkDICOMModule.h" // For export macro
+ #include "vtkDICOMConfig.h" // For configuration details
+ #include "vtkDICOMCharacterSet.h" // For character sets
+@@ -319,7 +320,7 @@
+   //@{
+   using Superclass::Update;
+   //! Update both the image and, if present, the overlay
+-  void Update() VTK_DICOM_OVERRIDE;
++  vtkDICOMAlgorithm::UpdateReturnType Update() VTK_DICOM_OVERRIDE;
+   //@}
+ #endif
+ 
