From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] opencv4: include iostream in all viz sources
Date: Thu, 31 Dec 2026 01:46:49 +0000
Message-ID: <609675.patch.b2efc378c5b4@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/b2efc378c5b4c4804b9c940083f6a099e64580a3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014649._VDiaitKYkJuM6aUuGCB65ESWhVbSv4SEQn59UstUs4@z>

The vtkVizInteractorStyle fix did not cover widget.cpp and other viz sources, which also use std::cerr without including <iostream>. Add the include to the shared viz precompiled header.
---
 pkgs/development/libraries/opencv/viz-vtk-9.6.patch | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/opencv/viz-vtk-9.6.patch b/pkgs/development/libraries/opencv/viz-vtk-9.6.patch
index b8b19d509cae..001419cd3a4a 100644
--- a/pkgs/development/libraries/opencv/viz-vtk-9.6.patch
+++ b/pkgs/development/libraries/opencv/viz-vtk-9.6.patch
@@ -1,3 +1,13 @@
+--- a/opencv_contrib/viz/src/precomp.hpp
++++ b/opencv_contrib/viz/src/precomp.hpp
+@@ -46,6 +46,7 @@
+ #ifndef __OPENCV_VIZ_PRECOMP_HPP__
+ #define __OPENCV_VIZ_PRECOMP_HPP__
+ 
++#include <iostream>
+ #include <map>
+ #include <ctime>
+ #include <list>
 --- a/opencv_contrib/viz/src/vtk/vtkVizInteractorStyle.cpp
 +++ b/opencv_contrib/viz/src/vtk/vtkVizInteractorStyle.cpp
 @@ -44,6 +44,7 @@
