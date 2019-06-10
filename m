From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Mon, 10 Jun 2019 20:03:30 +0000
Message-ID: <62933.c500573226@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500573226
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like just reverting d21b670 and patching up a few omissions makes something that at least builds `libMesaOpenCL.so` (in mesa-drivers) and even `/run/opengl-driver/etc/OpenCL/vendors/mesa.icd` seems to show up correctly.  I guess mesa-drivers is already in `hardware.opengl.extraPackages`.  Before I create an `opencl` output, I'd like to understand whether it's still worthwhile.  mesa-drivers already looks pretty large, so is the overhead of carrying libclang all that significant?

Also, I can't yet claim that it actually works.  The Mesa OpenCL ICD is picked up just fine, but my device (Vega 64 GPU) is not found.  Haven't investigated closely yet.  It should be supported, as it works fine in the Mesa that Fedora ships.

In case anyone is curious, these are the changes I made:

```
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 5bc1dfaf878..4826722c956 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -10,6 +10,7 @@
 , vulkanDrivers ? null
 , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" "drm" ]
 , OpenGL, Xplugin
+, libclc
 }:
 
 /** Packaging design:
@@ -69,6 +70,7 @@ in
 let
   version = "18.3.4";
   branch  = head (splitString "." version);
+  clang = if llvmPackages ? clang-unwrapped then llvmPackages.clang-unwrapped else llvmPackages.clang;
 in
 
 let self = stdenv.mkDerivation {
@@ -131,7 +133,9 @@ let self = stdenv.mkDerivation {
     "--enable-llvm-shared-libs"
     (enableFeature stdenv.isLinux "omx-bellagio")
     (enableFeature stdenv.isLinux "va")
-    "--disable-opencl"
+   "--enable-opencl"
+   "--enable-opencl-icd"
+   "--with-clang-libdir=${clang}/lib"
   ];
 
   nativeBuildInputs = [
@@ -147,7 +151,7 @@ let self = stdenv.mkDerivation {
   buildInputs = with xorg; [
     expat llvmPackages.llvm libglvnd xorgproto
     libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
-    libffi libvdpau libelf libXvMC
+    libffi libvdpau libelf libXvMC libclc clang
     libpthreadstubs openssl /*or another sha1 provider*/
   ] ++ lib.optionals (elem "wayland" eglPlatforms) [ wayland wayland-protocols ]
     ++ lib.optionals stdenv.isLinux [ valgrind-light libomxil-bellagio libva-minimal ];
@@ -173,7 +177,9 @@ let self = stdenv.mkDerivation {
       $out/lib/vdpau         \
       $out/lib/bellagio      \
       $out/lib/libxatracker* \
-      $out/lib/libvulkan_*
+      $out/lib/libvulkan_*   \
+      $out/lib/gallium-pipe  \
+      $out/lib/libMesaOpenCL*
 
     # Move other drivers to a separate output
     mv $out/lib/dri/* $drivers/lib/dri # */
```
