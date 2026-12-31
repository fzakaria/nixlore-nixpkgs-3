From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] pcl: fix build with VTK 9.7
Date: Thu, 31 Dec 2026 01:46:37 +0000
Message-ID: <609675.patch.e4367fdad596@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/e4367fdad596368d1f6f0fa74e5b0e1fe26bff63
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014637.0y5QxdPgHIZ4AG6J9LDrBk8lGxEGHrSMDIE_nn-pWRs@z>

Backport upstream commit 4db3dc4f6588 (see PointCloudLibrary/pcl#6509).
---
 pkgs/by-name/pc/pcl/package.nix   |  3 +++
 pkgs/by-name/pc/pcl/vtk-9.7.patch | 24 ++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pc/pcl/vtk-9.7.patch

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 847dc2e56ac0..e39b6780f695 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/PointCloudLibrary/pcl/commit/99333442ac63971297b4cdd05fab9d2bd2ff57a4.patch";
       hash = "sha256-5vg8VjxoAfEOx9n7Tby1DXe1u4rn+zharkefUovLHv0=";
     })
+    # Replace RemoveActor2D, removed in VTK 9.7; to be removed at next release after 1.15.1
+    # https://github.com/PointCloudLibrary/pcl/commit/4db3dc4f6588b1ba8a807087d8ed6c48d56b1a6d
+    ./vtk-9.7.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/pc/pcl/vtk-9.7.patch b/pkgs/by-name/pc/pcl/vtk-9.7.patch
new file mode 100644
index 000000000000..7677d4a527b7
--- /dev/null
+++ b/pkgs/by-name/pc/pcl/vtk-9.7.patch
@@ -0,0 +1,24 @@
+From 4db3dc4f6588b1ba8a807087d8ed6c48d56b1a6d Mon Sep 17 00:00:00 2001
+From: Markus Vieth <39675748+mvieth@users.noreply.github.com>
+Date: Sat, 17 Jan 2026 15:50:25 +0100
+Subject: [PATCH] Replace deprecated VTK function
+
+On the VTK master branch, the function is already removed.
+Related to https://github.com/PointCloudLibrary/pcl/pull/6314/commits/7e4f6e844bfd1a54a61337324ae23cf49113e800
+---
+ visualization/src/histogram_visualizer.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/visualization/src/histogram_visualizer.cpp b/visualization/src/histogram_visualizer.cpp
+index 3be17dd8c44..c537a14e472 100644
+--- a/visualization/src/histogram_visualizer.cpp
++++ b/visualization/src/histogram_visualizer.cpp
+@@ -170,7 +170,7 @@ void
+ pcl::visualization::PCLHistogramVisualizer::reCreateActor (
+     const vtkSmartPointer<vtkDoubleArray> &xy_array, RenWinInteract* renwinupd, const int hsize)
+ {
+-  renwinupd->ren_->RemoveActor2D (renwinupd->xy_plot_);
++  renwinupd->ren_->RemoveViewProp (renwinupd->xy_plot_);
+   renwinupd->xy_plot_->RemoveAllDataSetInputConnections ();
+   
+   double min_max[2];
