From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Fri, 05 Feb 2016 23:41:21 +0000
Message-ID: <12759.c180625413@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-180625413
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I tested the mesa-noglu package with `--disable-llvm-shared-libs` and it works fine.

I looked at the output size and I'm honestly shocked at how small it is:

```
andy@nixos:~/dev/tetris$ ls -ahl /nix/store/hk00pskjnhllqqvsj0wmpiyaqf7x27cw-mesa-noglu-11.0.8/lib/
total 1.3M
dr-xr-xr-x 3 root nixbld 4.0K Dec 31  1969 .
dr-xr-xr-x 6 root nixbld 4.0K Dec 31  1969 ..
-r-xr-xr-x 1 root nixbld 2.6K Dec 31  1969 libEGL.la
lrwxrwxrwx 1 root nixbld   15 Dec 31  1969 libEGL.so -> libEGL.so.1.0.0
lrwxrwxrwx 1 root nixbld   15 Dec 31  1969 libEGL.so.1 -> libEGL.so.1.0.0
-r-xr-xr-x 1 root nixbld 192K Dec 31  1969 libEGL.so.1.0.0
-r-xr-xr-x 1 root nixbld 1.6K Dec 31  1969 libgbm.la
lrwxrwxrwx 1 root nixbld   15 Dec 31  1969 libgbm.so -> libgbm.so.1.0.0
lrwxrwxrwx 1 root nixbld   15 Dec 31  1969 libgbm.so.1 -> libgbm.so.1.0.0
-r-xr-xr-x 1 root nixbld  67K Dec 31  1969 libgbm.so.1.0.0
-r-xr-xr-x 1 root nixbld  983 Dec 31  1969 libglapi.la
lrwxrwxrwx 1 root nixbld   17 Dec 31  1969 libglapi.so -> libglapi.so.0.0.0
lrwxrwxrwx 1 root nixbld   17 Dec 31  1969 libglapi.so.0 -> libglapi.so.0.0.0
-r-xr-xr-x 1 root nixbld 247K Dec 31  1969 libglapi.so.0.0.0
-r-xr-xr-x 1 root nixbld 1.3K Dec 31  1969 libGLESv1_CM.la
lrwxrwxrwx 1 root nixbld   21 Dec 31  1969 libGLESv1_CM.so -> libGLESv1_CM.so.1.1.0
lrwxrwxrwx 1 root nixbld   21 Dec 31  1969 libGLESv1_CM.so.1 -> libGLESv1_CM.so.1.1.0
-r-xr-xr-x 1 root nixbld  23K Dec 31  1969 libGLESv1_CM.so.1.1.0
-r-xr-xr-x 1 root nixbld 1.2K Dec 31  1969 libGLESv2.la
lrwxrwxrwx 1 root nixbld   18 Dec 31  1969 libGLESv2.so -> libGLESv2.so.2.0.0
lrwxrwxrwx 1 root nixbld   18 Dec 31  1969 libGLESv2.so.2 -> libGLESv2.so.2.0.0
-r-xr-xr-x 1 root nixbld  39K Dec 31  1969 libGLESv2.so.2.0.0
-r-xr-xr-x 1 root nixbld 3.3K Dec 31  1969 libGL.la
lrwxrwxrwx 1 root nixbld   14 Dec 31  1969 libGL.so -> libGL.so.1.2.0
lrwxrwxrwx 1 root nixbld   14 Dec 31  1969 libGL.so.1 -> libGL.so.1.2.0
-r-xr-xr-x 1 root nixbld 671K Dec 31  1969 libGL.so.1.2.0
-r-xr-xr-x 1 root nixbld 1000 Dec 31  1969 libwayland-egl.la
lrwxrwxrwx 1 root nixbld   23 Dec 31  1969 libwayland-egl.so -> libwayland-egl.so.1.0.0
lrwxrwxrwx 1 root nixbld   23 Dec 31  1969 libwayland-egl.so.1 -> libwayland-egl.so.1.0.0
-r-xr-xr-x 1 root nixbld 7.1K Dec 31  1969 libwayland-egl.so.1.0.0
dr-xr-xr-x 2 root nixbld 4.0K Dec 31  1969 pkgconfig
```

``` diff
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
     "--with-egl-platforms=x11,wayland,drm"

     "--enable-gallium-llvm"
-    "--enable-llvm-shared-libs"
+    "--disable-llvm-shared-libs"
   ] ++ optional enableTextureFloats "--enable-texture-float"
     ++ optional grsecEnabled "--enable-glx-rts"; # slight performance degradation, enable only for grsec
```
