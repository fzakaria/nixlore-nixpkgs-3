From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Tue, 28 May 2019 22:03:21 +0000
Message-ID: <62177.patch.6b2a864d05aa@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177/commits/6b2a864d05aaf14393e6f5ba2a37ab2eeadef20f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When no libGL drivers are found, we will fall back to “libGLX_mesa.so”
which corresponds to the mesa “swrast” driver. This uses some X11 apis
for rendering, and is suitable for many use cases of . This is still
not as good as having the hardware drivers. Adding libGLX_mesa.so to
the closures ends up adding about 1MB, which is signifcant but still
acceptable.

Fixes #62032
Fixes #62169
Fixes #9415
---
 .../add-opengl-runpath/default.nix            |  3 ++-
 .../add-opengl-runpath/setup-hook.sh          |  8 ++++++--
 .../libraries/libglvnd/default.nix            | 14 ++++++--------
 .../libraries/libglvnd/mesa-fallback.patch    | 19 +++++++++++++++++++
 pkgs/development/libraries/mesa/default.nix   |  9 ++++++++-
 5 files changed, 41 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/libraries/libglvnd/mesa-fallback.patch

diff --git a/pkgs/build-support/add-opengl-runpath/default.nix b/pkgs/build-support/add-opengl-runpath/default.nix
index 5cab0937e074..d7913e27bb88 100644
--- a/pkgs/build-support/add-opengl-runpath/default.nix
+++ b/pkgs/build-support/add-opengl-runpath/default.nix
@@ -1,9 +1,10 @@
-{ lib, stdenv }:
+{ lib, stdenv, mesa }:
 
 stdenv.mkDerivation {
   name = "add-opengl-runpath";
 
   driverLink = "/run/opengl-driver" + lib.optionalString stdenv.isi686 "-32";
+  swrast = if mesa ? swrast then mesa.swrast else null;
 
   buildCommand = ''
     mkdir -p $out/nix-support
diff --git a/pkgs/build-support/add-opengl-runpath/setup-hook.sh b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
index e556e7ead2a7..612743940089 100644
--- a/pkgs/build-support/add-opengl-runpath/setup-hook.sh
+++ b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
@@ -5,6 +5,11 @@
 # actually sets RUNPATH not RPATH, which applies only to dependencies of the binary
 # it set on (including for dlopen), so the RUNPATH must indeed be set on these
 # libraries and would not work if set only on executables.
+
+# When no installed OpenGL drivers are available, we can fall back to
+# the vendor-neutral mesa swrast driver. This is about 1MB, but it’s
+# very important to have a fallback if we can’t find any drivers
+# installed.
 addOpenGLRunpath() {
     local forceRpath=
 
@@ -23,7 +28,6 @@ addOpenGLRunpath() {
     for file in "$@"; do
         if ! isELF "$file"; then continue; fi
         local origRpath="$(patchelf --print-rpath "$file")"
-        patchelf --set-rpath "@driverLink@/lib:$origRpath" ${forceRpath:+--force-rpath} "$file"
+        patchelf --set-rpath "@driverLink@/lib:$origRpath:@swrast@/lib" ${forceRpath:+--force-rpath} "$file"
     done
 }
-
diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
index 62c6b45c5d45..d12e93f66cfb 100644
--- a/pkgs/development/libraries/libglvnd/default.nix
+++ b/pkgs/development/libraries/libglvnd/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, autoreconfHook, python2, pkgconfig, libX11, libXext, xorgproto, addOpenGLRunpath }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, autoreconfHook, python2, pkgconfig, libX11, libXext, xorgproto
+, addOpenGLRunpath }:
 
 stdenv.mkDerivation rec {
   name = "libglvnd-${version}";
@@ -11,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "1a126lzhd2f04zr3rvdl6814lfl0j077spi5dsf2alghgykn5iif";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig python2 addOpenGLRunpath ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig python2 ];
   buildInputs = [ libX11 libXext xorgproto ];
 
   postPatch = lib.optionalString stdenv.isDarwin ''
@@ -36,6 +37,9 @@ stdenv.mkDerivation rec {
       url = "https://github.com/NVIDIA/libglvnd/commit/0177ade40262e31a80608a8e8e52d3da7163dccf.patch";
       sha256 = "1rnz5jw2gvx4i1lcp0k85jz9xgr3dgzsd583m2dlxkaf2a09j89d";
     })
+
+    # Fallback to mesa when no other drivers are found.
+    ./mesa-fallback.patch
   ] ++ stdenv.lib.optional stdenv.isDarwin
     (fetchpatch {
       url = "https://github.com/NVIDIA/libglvnd/commit/294ccb2f49107432567e116e13efac586580a4cc.patch";
@@ -43,12 +47,6 @@ stdenv.mkDerivation rec {
     });
   outputs = [ "out" "dev" ];
 
-  # Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
-  # See the explanation in addOpenGLRunpath.
-  postFixup = ''
-    addOpenGLRunpath $out/lib/libGLX.so $out/lib/libEGL.so
-  '';
-
   passthru = { inherit (addOpenGLRunpath) driverLink; };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/libglvnd/mesa-fallback.patch b/pkgs/development/libraries/libglvnd/mesa-fallback.patch
new file mode 100644
index 000000000000..d14b2c3f3726
--- /dev/null
+++ b/pkgs/development/libraries/libglvnd/mesa-fallback.patch
@@ -0,0 +1,19 @@
+Fallback to mesa when no drivers are found.
+
+diff --git a/src/GLX/libglxmapping.c b/src/GLX/libglxmapping.c
+index be384f8..a8d751f 100644
+--- a/src/GLX/libglxmapping.c
++++ b/src/GLX/libglxmapping.c
+@@ -429,6 +429,12 @@ __GLXvendorInfo *__glXLookupVendorByName(const char *vendorName)
+             if (filename) {
+                 vendor->dlhandle = dlopen(filename, RTLD_LAZY);
+             }
++
++            if (vendor->dlhandle == NULL) {
++                // Try the bundled vendor name if the above fails
++                filename = ConstructVendorLibraryFilename("mesa");
++                vendor->dlhandle = dlopen(filename, RTLD_LAZY);
++            }
+             free(filename);
+             if (vendor->dlhandle == NULL) {
+                 goto fail;
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c9ce97849e1a..f2aecb4d776f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -96,7 +96,7 @@ let self = stdenv.mkDerivation {
   ];
 
   outputs = [ "out" "dev" "drivers" ]
-            ++ lib.optional (elem "swrast" galliumDrivers) "osmesa";
+            ++ lib.optionals (elem "swrast" galliumDrivers) [ "swrast" "osmesa" ];
 
   # TODO: Figure out how to enable opencl without having a runtime dependency on clang
   configureFlags = [
@@ -199,6 +199,13 @@ let self = stdenv.mkDerivation {
     # move vendor files
     mv $out/share/ $drivers/
 
+    # move swrast to its own output
+    if [ -n "$swrast" ]; then
+      mkdir -p $swrast/lib
+      mv $drivers/lib/lib*_mesa* $swrast/lib
+      ln -s $swrast/lib $drivers/lib
+    fi
+
     # Update search path used by glvnd
     for js in $drivers/share/glvnd/egl_vendor.d/*.json; do
       substituteInPlace "$js" --replace '"libEGL_' '"'"$drivers/lib/libEGL_"
