From: "Kovacsics Robert" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-opengl: fix dynamic loading of libraries
Date: Fri, 08 May 2020 16:57:27 +0000
Message-ID: <87281.patch.267675e2b341@nixpkgs.nixlore.dev>
In-Reply-To: <87281@nixpkgs.nixlore.dev>
References: <87281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87281/commits/267675e2b34111623e8793d8f67f8fb38c1098e3
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-opengl/default.nix     | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-opengl/default.nix b/pkgs/development/guile-modules/guile-opengl/default.nix
index e1e04ecfe699..58179f1273df 100644
--- a/pkgs/development/guile-modules/guile-opengl/default.nix
+++ b/pkgs/development/guile-modules/guile-opengl/default.nix
@@ -1,4 +1,11 @@
-{ stdenv, fetchurl, pkgconfig, guile }:
+{ stdenv
+, fetchurl
+, pkgconfig
+, guile
+, libGL
+, libGLU
+, freeglut
+}:
 
 let
   name = "guile-opengl-${version}";
@@ -11,6 +18,15 @@ in stdenv.mkDerivation {
     sha256 = "13qfx4xh8baryxqrv986l848ygd0piqwm6s2s90pxk9c0m9vklim";
   };
 
+  patchPhase = ''
+    substituteInPlace glx/runtime.scm \
+      --replace '(dynamic-link "libGL")' '(dynamic-link "${libGL}/lib/libGL.so")'
+    substituteInPlace glu/runtime.scm \
+      --replace '(dynamic-link "libGLU")' '(dynamic-link "${libGLU}/lib/libGLU.so")'
+    substituteInPlace glut/runtime.scm \
+      --replace '(dynamic-link "libglut")' '(dynamic-link "${freeglut}/lib/libglut.so")'
+  '';
+
   nativeBuildInputs = [ pkgconfig guile ];
 
   meta = with stdenv.lib; {
