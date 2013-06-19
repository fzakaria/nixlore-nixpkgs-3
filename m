From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mesa without moving drivers to a separate location, because this breaks weston.
Date: Wed, 19 Jun 2013 02:18:22 +0000
Message-ID: <649.patch.c1f1c499083b@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649/commits/c1f1c499083b8f665ccedc1241aac219bff4482b
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 44 ---------------------
 pkgs/top-level/all-packages.nix             | 14 +++++--
 2 files changed, 10 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index cd9a649ce585..859401b1feca 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -48,13 +48,9 @@ stdenv.mkDerivation {
       -i src/egl/main/Makefile.am
   '';
 
-  outputs = ["out" "drivers"];
-
   preConfigure = "./autogen.sh";
 
   configureFlags = with stdenv.lib; [
-    "--with-dri-driverdir=$(drivers)/lib/dri"
-    "--with-egl-driver-dir=$(drivers)/lib/egl"
     "--with-dri-searchpath=${driverLink}/lib/dri"
 
     "--enable-dri"
@@ -96,46 +92,6 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   doCheck = true;
 
-  # move gallium-related stuff to $drivers, so $out doesn't depend on LLVM
-  # ToDo: probably not all .la files are completely fixed, but it shouldn't matter
-  postInstall = with stdenv.lib; ''
-    mv -t "$drivers/lib/" \
-  '' + optionalString enableExtraFeatures ''
-      `#$out/lib/libXvMC*` \
-      $out/lib/vdpau \
-      $out/lib/libOSMesa* \
-      $out/lib/gallium-pipe \
-  '' + ''
-      $out/lib/libdricore* \
-      $out/lib/libgallium* \
-      $out/lib/libxatracker*
-
-  '' + /* now fix references in .la files */ ''
-    sed "/^libdir=/s,$out,$drivers," -i \
-  '' + optionalString enableExtraFeatures ''
-      `#$drivers/lib/libXvMC*.la` \
-      $drivers/lib/vdpau/*.la \
-      $drivers/lib/libOSMesa*.la \
-      $drivers/lib/gallium-pipe/*.la \
-  '' + ''
-      $drivers/lib/libgallium.la \
-      $drivers/lib/libdricore*.la
-
-    sed "s,$out\(/lib/\(libdricore[0-9\.]*\|libgallium\).la\),$drivers\1,g" \
-      -i $drivers/lib/*.la $drivers/lib/*/*.la
-
-  '' + /* work around bug #529, but maybe $drivers should also be patchelf-ed */ ''
-    find $drivers/ -type f -executable -print0 | xargs -0 strip -S || true
-
-  '' + /* add RPATH so the drivers can find the moved libgallium and libdricore9 */ ''
-    for lib in $drivers/lib/*.so* $drivers/lib/*/*.so*; do
-      if [[ ! -L "$lib" ]]; then
-        patchelf --set-rpath "$(patchelf --print-rpath $lib):$drivers/lib" "$lib"
-      fi
-    done
-  '';
-  #ToDo: @vcunat isn't sure if drirc will be found when in $out/etc/, but it doesn't seem important ATM
-
   passthru = { inherit libdrm; inherit version; };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 470ef46aeaf4..ea5480e03968 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4811,16 +4811,22 @@ let
   mesaSupported = lib.elem system lib.platforms.mesaPlatforms;
 
   mesa_original = callPackage ../development/libraries/mesa { };
-  mesa_noglu = if stdenv.isDarwin then darwinX11AndOpenGL
-    else mesa_original;
-  mesa_drivers = mesa_original.drivers;
+  mesa_original_full = lowPrio (pkgs.appendToName "full" (mesa_original.override { enableExtraFeatures = true; }));
+  mesa_noglu = if stdenv.isDarwin then darwinX11AndOpenGL else mesa_original;
+  mesa_noglu_full = if stdenv.isDarwin then darwinX11AndOpenGL else mesa_original_full;
+  mesa_drivers = mesa_original;
+  mesa_drivers_full = mesa_original_full;
   mesa_glu = callPackage ../development/libraries/mesa-glu { };
   mesa = if stdenv.isDarwin then darwinX11AndOpenGL
     else buildEnv {
       name = "mesa-${mesa_noglu.version}";
       paths = [ mesa_glu mesa_noglu ];
     };
-  mesa_full = pkgs.appendToName "full" (mesa_noglu.override { enableExtraFeatures = true; });
+  mesa_full = if stdenv.isDarwin then darwinX11AndOpenGL
+    else buildEnv {
+      name = "mesa-${mesa_noglu_full.version}";
+      paths = [ mesa_glu mesa_noglu_full ];
+    };
   darwinX11AndOpenGL = callPackage ../os-specific/darwin/native-x11-and-opengl { };
 
   metaEnvironment = recurseIntoAttrs (let callPackage = newScope pkgs.metaEnvironment; in rec {
