From: "Pamelloes" <pamelloes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Made OpenGL a propagated dependency for mesa on darwin (fixes a host of building errors, especially in haskell pacakges). Also fixed freeglut on darwin.
Date: Mon, 15 Feb 2016 20:42:49 +0000
Message-ID: <13014.patch.8d278b47c103@nixpkgs.nixlore.dev>
In-Reply-To: <13014@nixpkgs.nixlore.dev>
References: <13014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13014/commits/8d278b47c1038dca5e1e8bd884e314becbff48e2
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamelloes <pamelloes@gmail.com>
---
 pkgs/development/libraries/freeglut/default.nix    | 8 ++++++++
 pkgs/development/libraries/mesa-darwin/default.nix | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/freeglut/default.nix b/pkgs/development/libraries/freeglut/default.nix
index 368a1e274878..4135c451eebc 100644
--- a/pkgs/development/libraries/freeglut/default.nix
+++ b/pkgs/development/libraries/freeglut/default.nix
@@ -11,6 +11,14 @@ in stdenv.mkDerivation {
 
   buildInputs = [ libXi libXrandr libXxf86vm mesa xlibsWrapper cmake ];
 
+  cmakeFlags = stdenv.lib.optionals stdenv.isDarwin [
+                 "-DOPENGL_INCLUDE_DIR=${mesa}/include"
+                 "-DOPENGL_gl_LIBRARY:FILEPATH=${mesa}/lib/libGL.dylib"
+                 "-DOPENGL_glu_LIBRARY:FILEPATH=${mesa}/lib/libGLU.dylib"
+                 "-DFREEGLUT_BUILD_DEMOS:BOOL=OFF"
+                 "-DFREEGLUT_BUILD_STATIC:BOOL=OFF"
+               ];
+
   meta = with stdenv.lib; {
     description = "Create and manage windows containing OpenGL contexts";
     longDescription = ''
diff --git a/pkgs/development/libraries/mesa-darwin/default.nix b/pkgs/development/libraries/mesa-darwin/default.nix
index af8b4e1179ce..0ae17b4d3f61 100644
--- a/pkgs/development/libraries/mesa-darwin/default.nix
+++ b/pkgs/development/libraries/mesa-darwin/default.nix
@@ -25,6 +25,8 @@ let
       libffi libvdpau
     ] ++ stdenv.lib.optionals stdenv.isDarwin [ OpenGL apple_sdk.sdk Xplugin ];
 
+    propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ OpenGL ];
+
     postUnpack = ''
       ln -s darwin $sourceRoot/configs/current
     '';
