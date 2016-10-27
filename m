From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-loader: fix search paths, install dev files
Date: Thu, 27 Oct 2016 02:36:15 +0000
Message-ID: <19920.patch.6c95a185f05c@nixpkgs.nixlore.dev>
In-Reply-To: <19920@nixpkgs.nixlore.dev>
References: <19920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19920/commits/6c95a185f05ce29f79b41cac31c1ad4b742817f1
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loader still does not properly search $XDG_DATA_DIRS for layers, but
these relatively uninvasive changes let it find the packaged layers and
the system's drivers. Headers are also installed.
---
 .../libraries/vulkan-loader/default.nix       | 46 +++++++++++++------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 4c00bb861425..3e0f3fc935f5 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchgit, fetchFromGitHub, cmake, pkgconfig, git, python3,
-  python3Packages, glslang, spirv-tools, x11, libxcb, wayland }:
+  python3Packages, glslang, spirv-tools, x11, libxcb, wayland, jq }:
 
 assert stdenv.system == "x86_64-linux";
-
+with stdenv.lib;
 let
   version = "1.0.26.0";
   src = fetchFromGitHub {
@@ -11,7 +11,7 @@ let
     rev = "sdk-${version}";
     sha256 = "157m746hc76xrxd3qq0f44f5dy7pjbz8cx74ykqrlbc7rmpjpk58";
   };
-  getRev = name: builtins.substring 0 40 (builtins.readFile "${src}/${name}_revision");
+  driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";
 in
 
 stdenv.mkDerivation rec {
@@ -19,17 +19,20 @@ stdenv.mkDerivation rec {
   inherit version src;
 
   prePatch = ''
-    if [ "$(cat '${src}/spirv-tools_revision')" != '${spirv-tools.src.rev}' ] \
-      || [ "$(cat '${src}/spirv-headers_revision')" != '${spirv-tools.headers.rev}' ] \
-      || [ "$(cat '${src}/glslang_revision')" != '${glslang.src.rev}' ]
-    then
-      echo "Version mismatch, aborting!"
-      false
-    fi
+    checkRev() {
+      [ "$2" = $(cat "$1_revision") ] || (echo "ERROR: dependency $1 is revision $2 but should be revision" $(cat "$1_revision") && exit 1)
+    }
+    checkRev spirv-tools "${spirv-tools.src.rev}"
+    checkRev spirv-headers "${spirv-tools.headers.rev}"
+    checkRev glslang "${glslang.src.rev}"
+  '';
+
+  postPatch = ''
+    substituteInPlace loader/vk_loader_platform.h --replace '"/usr/"' '"${driverLink}/"'
   '';
 
   buildInputs = [ cmake pkgconfig git python3 python3Packages.lxml
-                  glslang spirv-tools x11 libxcb wayland
+                  glslang spirv-tools x11 libxcb wayland jq
                 ];
   enableParallelBuilding = true;
 
@@ -38,15 +41,28 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p $out/lib
-    mkdir -p $out/bin
-    cp loader/libvulkan.so* $out/lib
-    cp demos/vulkaninfo $out/bin
+    mkdir -p "$out/lib"
+    cp layers/lib* "$out/lib"
+    cp loader/libvulkan.so* "$out/lib"
+
+    mkdir -p $out/share/vulkan/explicit_layer.d
+    for FILE in layers/*.json; do # */
+      jq ".layer.library_path = \"$out/\" + .layer.library_path[2:]" < $FILE > tmp.json
+      mv tmp.json $FILE
+    done
+    cp layers/*.json "$out/share/vulkan/explicit_layer.d" #*/
+
+    mkdir -p "$out/bin"
+    cp demos/vulkaninfo "$out/bin"
+
+    cp -r ../include "$out/include"
   '';
 
   meta = with stdenv.lib; {
     description = "LunarG Vulkan loader";
     homepage    = http://www.lunarg.com;
     platforms   = platforms.linux;
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ ralith ];
   };
 }
