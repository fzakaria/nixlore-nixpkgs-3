From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freecad: add spacenav support
Date: Fri, 15 Jan 2016 11:15:35 +0000
Message-ID: <12402.patch.f7658d406190@nixpkgs.nixlore.dev>
In-Reply-To: <12402@nixpkgs.nixlore.dev>
References: <12402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12402/commits/f7658d406190814112d98ef616e486a139db5cb2
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 0390021d8397..2828a7762c29 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, cmake, coin3d, xercesc, ode, eigen, qt4, opencascade, gts
 , boost, zlib, python, swig, gfortran, soqt, libf2c, makeWrapper
-, matplotlib, pycollada, pyside, pysideTools, pysideShiboken }:
+, matplotlib, pycollada, pyside, pysideTools, pysideShiboken
+, spacenavSupport ? true, libspnav
+}:
 
 stdenv.mkDerivation rec {
   name = "freecad-${version}";
@@ -14,7 +16,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ cmake coin3d xercesc ode eigen qt4 opencascade gts boost
     zlib python swig gfortran soqt libf2c makeWrapper matplotlib
     pycollada pyside pysideShiboken pysideTools
-  ];
+  ]
+  ++ stdenv.lib.optional spacenavSupport libspnav;
 
   enableParallelBuilding = true;
 
