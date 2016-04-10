From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] paraview: compile catalyst with fortran support
Date: Sun, 10 Apr 2016 13:27:19 +0000
Message-ID: <14570.patch.aa19b166e227@nixpkgs.nixlore.dev>
In-Reply-To: <14570@nixpkgs.nixlore.dev>
References: <14570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14570/commits/aa19b166e22713113fa51e28d3145d69b2af69f1
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/paraview/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
index 3c7e99eca531..855ac56e058a 100644
--- a/pkgs/applications/graphics/paraview/default.nix
+++ b/pkgs/applications/graphics/paraview/default.nix
@@ -4,6 +4,8 @@
 , libxml2
 , mesa, libXt
 , boost, silo
+, fortranSupport ? true
+, gfortran
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +36,8 @@ stdenv.mkDerivation rec {
     # http://www.paraview.org/Wiki/VisIt_Database_Bridge
     "-DPARAVIEW_USE_VISITBRIDGE:BOOL=ON"
     "-DVISIT_BUILD_READER_Silo:BOOL=ON"
+
+    "-DPARAVIEW_ENABLE_CATALYST=ON"
   ];
 
   # https://bugzilla.redhat.com/show_bug.cgi?id=1138466
@@ -41,7 +45,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ cmake qt4 mpich2 python libxml2 mesa libXt boost silo ];
+  buildInputs = [ cmake qt4 mpich2 python libxml2 mesa libXt boost silo
+    ] ++ stdenv.lib.optionals fortranSupport [ gfortran ];
 
   meta = {
     homepage = "http://www.paraview.org/";
