From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kicad: python2 -> python3
Date: Tue, 05 Nov 2019 03:19:59 +0000
Message-ID: <72813.patch.ee424e4dcd0d@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813/commits/ee424e4dcd0ddaba45823647a5080bd7a9400742
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/default.nix     | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 5d069c5a219f..d3b888f478a5 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -4,7 +4,7 @@
 , wrapGAppsHook
 , oceSupport ? true, opencascade
 , ngspiceSupport ? true, libngspice
-, swig, python, pythonPackages
+, swig, python3, python3Packages
 , lndir
 }:
 
@@ -35,19 +35,12 @@ in stdenv.mkDerivation rec {
     sha256 = "1r60dgh6aalbpq1wsmpyxkz0nn4ck8ydfdjcrblpl69k5rks5k2j";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeModules/KiCadVersion.cmake \
-      --replace no-vcs-found ${version}
-  '';
-
   cmakeFlags = [
     "-DKICAD_SCRIPTING=ON"
+    "-DKICAD_SCRIPTING_PYTHON3=ON"
     "-DKICAD_SCRIPTING_MODULES=ON"
     "-DKICAD_SCRIPTING_WXPYTHON=ON"
-    # nix installs wxPython headers in wxPython package, not in wxwidget
-    # as assumed. We explicitely set the header location.
-    "-DCMAKE_CXX_FLAGS=-I${pythonPackages.wxPython}/include/wx-3.0"
-    "-DwxPYTHON_INCLUDE_DIRS=${pythonPackages.wxPython}/include/wx-3.0"
+    "-DKICAD_SCRIPTING_WXPYTHON_PHOENIX=ON"
   ] ++ optionals (oceSupport) [ "-DKICAD_USE_OCE=ON" "-DOCE_DIR=${opencascade}" ]
     ++ optional (ngspiceSupport) "-DKICAD_SPICE=ON";
 
@@ -56,16 +49,17 @@ in stdenv.mkDerivation rec {
     doxygen
     pkgconfig
     wrapGAppsHook
-    pythonPackages.wrapPython
+    python3Packages.wrapPython
     lndir
   ];
-  pythonPath = [ pythonPackages.wxPython ];
-  propagatedBuildInputs = [ pythonPackages.wxPython ];
+  pythonPath = [ python3Packages.wxPython_4_0 ];
+  propagatedBuildInputs = [ python3Packages.wxPython_4_0 ];
 
   buildInputs = [
-    libGLU_combined zlib libX11 wxGTK pcre libXdmcp glew glm libpthreadstubs
+    libGLU_combined zlib libX11 pcre libXdmcp glew glm libpthreadstubs
     cairo curl openssl boost
-    swig (python.withPackages (ps: with ps; [ wxPython ]))
+    swig (python3.withPackages (ps: with ps; [ wxPython_4_0 ]))
+    (wxGTK.override { withGtk2 = false; })
   ] ++ optional (oceSupport) opencascade
     ++ optional (ngspiceSupport) libngspice;
 
