From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa_drivers_glvnd: init
Date: Fri, 26 Jan 2018 06:26:23 +0000
Message-ID: <34282.patch.2c4d71b9a774@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282/commits/2c4d71b9a774f9b3c40f2e442d5fe370935d4493
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix           | 34 +++++++++++++++------
 pkgs/development/libraries/mesa/default.nix | 22 ++++++++++---
 pkgs/top-level/all-packages.nix             |  8 +++++
 3 files changed, 49 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index c2c36f02a143..c78d6fac2dd7 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -10,23 +10,26 @@ let
 
   videoDrivers = config.services.xserver.videoDrivers;
 
-  makePackage = p: pkgs.buildEnv {
-    name = "mesa-drivers+txc-${p.mesa_drivers.version}";
-    paths =
-      [ p.mesa_drivers
-        p.mesa_drivers.out # mainly for libGL
-        (if cfg.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
-      ];
-  };
+  makePackage = p:
+    let
+      mesa_drivers = if cfg.useGLVND then p.mesa_drivers_glvnd else p.mesa_drivers;
+    in pkgs.buildEnv {
+      name = "mesa-drivers+txc-${mesa_drivers.version}";
+      paths =
+        [ mesa_drivers
+          mesa_drivers.out # mainly for libGL
+          (if cfg.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
+        ];
+    };
 
   package = pkgs.buildEnv {
     name = "opengl-drivers";
-    paths = [ cfg.package ] ++ cfg.extraPackages;
+    paths = [ cfg.package ] ++ cfg.extraPackages ++ optional cfg.useGLVND pkgs.libglvnd;
   };
 
   package32 = pkgs.buildEnv {
     name = "opengl-drivers-32bit";
-    paths = [ cfg.package32 ] ++ cfg.extraPackages32;
+    paths = [ cfg.package32 ] ++ cfg.extraPackages32 ++ optional cfg.useGLVND pkgs_i686.libglvnd;
   };
 
 in
@@ -111,6 +114,17 @@ in
       '';
     };
 
+    hardware.opengl.useGLVND = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to use libglvnd for vendor-neutral dispatching. Useful in case you need to use
+        both Mesa and proprietary drivers without going into conflict, the last can be added via
+        <option>hardware.opengl.extraPackages</option> and
+        <option>hardware.opengl.extraPackages32</option>.
+      '';
+    };
+
   };
 
   config = mkIf cfg.enable {
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index d343bd1112d0..908d091f8958 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -11,6 +11,7 @@
 , galliumDrivers ? null
 , driDrivers ? null
 , vulkanDrivers ? null
+, useGLVND ? false, libglvnd
 }:
 
 /** Packaging design:
@@ -120,8 +121,6 @@ stdenv.mkDerivation {
     (enableFeature stdenv.isLinux "nine") # Direct3D in Wine
     "--enable-dri"
     "--enable-driglx-direct"
-    "--enable-gles1"
-    "--enable-gles2"
     "--enable-glx"
     "--enable-glx-tls"
     "--enable-gallium-osmesa" # used by wine
@@ -137,6 +136,10 @@ stdenv.mkDerivation {
     "--enable-omx"
     "--enable-va"
     "--disable-opencl"
+  ] ++ optionals useGLVND [
+    "--disable-gles1"
+    "--disable-gles2"
+    "--enable-libglvnd"
   ];
 
   nativeBuildInputs = [ autoreconfHook intltool pkgconfig file ];
@@ -152,7 +155,7 @@ stdenv.mkDerivation {
     libffi wayland wayland-protocols libvdpau libelf libXvMC
     libomxil-bellagio libva libpthreadstubs openssl/*or another sha1 provider*/
     valgrind-light python2
-  ];
+  ] ++ optional useGLVND libglvnd;
 
 
   enableParallelBuilding = true;
@@ -163,6 +166,11 @@ stdenv.mkDerivation {
     "localstatedir=\${TMPDIR}"
   ];
 
+  postBuild = optionalString useGLVND ''
+    substituteInPlace src/egl/Makefile.am \
+      --replace "@LIBGLVND_DATADIR@/glvnd/egl_vendor.d" "$out/share/glvnd/egl_vendor.d"
+  '';
+
   # TODO: probably not all .la files are completely fixed, but it shouldn't matter;
   postInstall = ''
     # move gallium-related stuff to $drivers, so $out doesn't depend on LLVM
@@ -188,7 +196,8 @@ stdenv.mkDerivation {
     substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace '$(drivers)' "${driverLink}"
   '' + optionalString (vulkanDrivers != []) ''
     # move share/vulkan/icd.d/
-    mv $out/share/ $drivers/
+    mkdir -p $drivers/share
+    mv $out/share/vulkan $drivers/share/
     # Update search path used by Vulkan (it's pointing to $out but
     # drivers are in $drivers)
     for js in $drivers/share/vulkan/icd.d/*.json; do
@@ -209,7 +218,10 @@ stdenv.mkDerivation {
     done
   '';
 
-  passthru = { inherit libdrm version driverLink; };
+  passthru = {
+    inherit libdrm driverLink;
+    version = "${optionalString useGLVND "glvnd-"}${version}";
+  };
 
   meta = with stdenv.lib; {
     description = "An open source implementation of OpenGL";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a48f43fc9ffe..e013c805c3fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10190,6 +10190,14 @@ with pkgs;
     };
     in mo.drivers
   );
+  mesa_drivers_glvnd = mesaDarwinOr (
+    let mo = mesa_noglu.override {
+      grsecEnabled = config.grsecurity or false;
+      enableTextureFloats = true;
+      useGLVND = true;
+    };
+    in mo.drivers
+  );
 
   # Please, avoid using this attribute.  It was meant as transitional hack
   # for packages that assume that libGLU and libGL live in the same prefix.
