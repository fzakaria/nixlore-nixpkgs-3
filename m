From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mesa: refactor to allow multiple versions
Date: Wed, 16 Nov 2016 00:11:45 +0000
Message-ID: <20454.patch.5ef5e4f07f37@nixpkgs.nixlore.dev>
In-Reply-To: <20454@nixpkgs.nixlore.dev>
References: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454/commits/5ef5e4f07f37f1529e0583a470ce685f1aa2c92f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix   | 184 ++----------------
 pkgs/development/libraries/mesa/generic.nix   | 178 +++++++++++++++++
 .../libraries/mesa/vulkan-icd-paths.patch     |  26 +++
 pkgs/top-level/all-packages.nix               |  17 +-
 4 files changed, 229 insertions(+), 176 deletions(-)
 create mode 100644 pkgs/development/libraries/mesa/generic.nix
 create mode 100644 pkgs/development/libraries/mesa/vulkan-icd-paths.patch

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c363cbcd3718..cbd23959bd01 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -1,182 +1,26 @@
-{ stdenv, fetchurl, fetchpatch
-, pkgconfig, intltool, autoreconfHook, substituteAll
-, file, expat, libdrm, xorg, wayland, openssl
-, llvmPackages, libffi, libomxil-bellagio, libva
-, libelf, libvdpau, python2
+{ stdenv
+, callPackage
+, substituteAll
+, systemd
 , grsecEnabled ? false
 , enableTextureFloats ? false # Texture floats are patented, see docs/patents.txt
-}:
-
-
-/** Packaging design:
-  - The basic mesa ($out) contains headers and libraries (GLU is in mesa_glu now).
-    This or the mesa attribute (which also contains GLU) are small (~ 2 MB, mostly headers)
-    and are designed to be the buildInput of other packages.
-  - DRI drivers are compiled into $drivers output, which is much bigger and
-    depends on LLVM. These should be searched at runtime in
-    "/run/opengl-driver{,-32}/lib/*" and so are kind-of impure (given by NixOS).
-    (I suppose on non-NixOS one would create the appropriate symlinks from there.)
-  - libOSMesa is in $osmesa (~4 MB)
-*/
+, ...
+} @ args :
 
 with stdenv.lib;
 
-if ! lists.elem stdenv.system platforms.mesaPlatforms then
-  throw "unsupported platform for Mesa"
-else
-
 let
-  version = "13.0.2";
-  branch  = head (splitString "." version);
-  driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";
-in
+  common = attr: callPackage ./generic.nix (args // attr);
 
-stdenv.mkDerivation {
-  name = "mesa-noglu-${version}";
+in {
 
-  src =  fetchurl {
-    urls = [
-      "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
-      "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
-      "https://launchpad.net/mesa/trunk/${version}/+download/mesa-${version}.tar.xz"
-    ];
+  mesa_13_0_2 = common {
+    version = "13.0.0";
     sha256 = "a6ed622645f4ed61da418bf65adde5bcc4bb79023c36ba7d6b45b389da4416d5";
+    enableRadv = true;
+    extraPatches = [
+      ./vulkan-icd-paths.patch
+    ];
   };
 
-  prePatch = "patchShebangs .";
-
-  # TODO:
-  #  revive ./dricore-gallium.patch when it gets ported (from Ubuntu), as it saved
-  #  ~35 MB in $drivers; watch https://launchpad.net/ubuntu/+source/mesa/+changelog
-  patches = [
-    ./glx_ro_text_segm.patch # fix for grsecurity/PaX
-    ./symlink-drivers.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/egl/main/egldriver.c \
-      --replace _EGL_DRIVER_SEARCH_DIR '"${driverLink}"'
-  '';
-
-  outputs = [ "out" "dev" "drivers" "osmesa" ];
-
-  # TODO: Figure out how to enable opencl without having a runtime dependency on clang
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-dri-driverdir=$(drivers)/lib/dri"
-    "--with-dri-searchpath=${driverLink}/lib/dri"
-    "--with-egl-platforms=x11,wayland,drm"
-  ]
-    ++ optionals (stdenv.system != "armv7l-linux") [
-      "--with-gallium-drivers=svga,i915,ilo,r300,r600,radeonsi,nouveau,freedreno,swrast"
-      "--with-dri-drivers=i915,i965,nouveau,radeon,r200,swrast"
-      "--with-vulkan-drivers=intel"
-  ]
-    ++ [
-    (enableFeature enableTextureFloats "texture-float")
-    (enableFeature grsecEnabled "glx-rts")
-    (enableFeature stdenv.isLinux "dri3")
-    (enableFeature stdenv.isLinux "nine") # Direct3D in Wine
-    "--enable-dri"
-    "--enable-driglx-direct"
-    "--enable-gles1"
-    "--enable-gles2"
-    "--enable-glx"
-    "--enable-glx-tls"
-    "--enable-gallium-osmesa" # used by wine
-    "--enable-gallium-llvm"
-    "--enable-egl"
-    "--enable-xa" # used in vmware driver
-    "--enable-gbm"
-    "--enable-xvmc"
-    "--enable-vdpau"
-    "--enable-shared-glapi"
-    "--enable-sysfs"
-    "--enable-llvm-shared-libs"
-    "--enable-omx"
-    "--enable-va"
-    "--disable-opencl"
-  ];
-
-  nativeBuildInputs = [ pkgconfig file ];
-
-  propagatedBuildInputs = with xorg;
-    [ libXdamage libXxf86vm ]
-    ++ optional stdenv.isLinux libdrm;
-
-  buildInputs = with xorg; [
-    autoreconfHook intltool expat llvmPackages.llvm
-    glproto dri2proto dri3proto presentproto
-    libX11 libXext libxcb libXt libXfixes libxshmfence
-    libffi wayland libvdpau libelf libXvMC
-    libomxil-bellagio libva libpthreadstubs openssl/*or another sha1 provider*/
-    (python2.withPackages (ps: [ ps.Mako ]))
-  ];
-
-
-  enableParallelBuilding = true;
-  doCheck = false;
-
-  installFlags = [
-    "sysconfdir=\${out}/etc"
-    "localstatedir=\${TMPDIR}"
-  ];
-
-  # TODO: probably not all .la files are completely fixed, but it shouldn't matter;
-  postInstall = ''
-    # move gallium-related stuff to $drivers, so $out doesn't depend on LLVM
-    mv -t "$drivers/lib/"    \
-      $out/lib/libXvMC*      \
-      $out/lib/d3d           \
-      $out/lib/vdpau         \
-      $out/lib/bellagio      \
-      $out/lib/libxatracker* \
-      $out/lib/libvulkan_*
-
-    # move share/vulkan/icd.d/
-    mv $out/share/ $drivers/
-    # Update search path used by Vulkan (it's pointing to $out but
-    # drivers are in $drivers)
-    for js in $drivers/share/vulkan/icd.d/*.json; do
-      substituteInPlace "$js" --replace "$out" "$drivers"
-    done
-
-    mv $out/lib/dri/* $drivers/lib/dri # */
-    rmdir "$out/lib/dri"
-
-    # move libOSMesa to $osmesa, as it's relatively big
-    mkdir -p {$osmesa,$drivers}/lib/
-    mv -t $osmesa/lib/ $out/lib/libOSMesa*
-
-    # now fix references in .la files
-    sed "/^libdir=/s,$out,$osmesa," -i $osmesa/lib/libOSMesa*.la
-
-    # set the default search path for DRI drivers; used e.g. by X server
-    substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace '$(drivers)' "${driverLink}"
-  '';
-
-  # TODO:
-  #  @vcunat isn't sure if drirc will be found when in $out/etc/;
-  #  check $out doesn't depend on llvm: builder failures are ignored
-  #  for some reason grep -qv '${llvmPackages.llvm}' -R "$out";
-  postFixup = ''
-    # add RPATH so the drivers can find the moved libgallium and libdricore9
-    # moved here to avoid problems with stripping patchelfed files
-    for lib in $drivers/lib/*.so* $drivers/lib/*/*.so*; do
-      if [[ ! -L "$lib" ]]; then
-        patchelf --set-rpath "$(patchelf --print-rpath $lib):$drivers/lib" "$lib"
-      fi
-    done
-  '';
-
-  passthru = { inherit libdrm version driverLink; };
-
-  meta = with stdenv.lib; {
-    description = "An open source implementation of OpenGL";
-    homepage = http://www.mesa3d.org/;
-    license = licenses.mit; # X11 variant, in most files
-    platforms = platforms.mesaPlatforms;
-    maintainers = with maintainers; [ eduarrrd vcunat ];
-  };
 }
diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
new file mode 100644
index 000000000000..734426bf99de
--- /dev/null
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -0,0 +1,178 @@
+{ stdenv, fetchurl, fetchpatch
+, pkgconfig, intltool, autoreconfHook
+, file, expat, libdrm, xorg, wayland, openssl
+, llvmPackages, libffi, libomxil-bellagio, libva
+, libelf, libvdpau, python2
+, grsecEnabled ? false
+, enableTextureFloats ? false # Texture floats are patented, see docs/patents.txt
+, version
+, sha256
+, extraPatches ? []
+, ...
+}:
+
+
+/** Packaging design:
+  - The basic mesa ($out) contains headers and libraries (GLU is in mesa_glu now).
+    This or the mesa attribute (which also contains GLU) are small (~ 2 MB, mostly headers)
+    and are designed to be the buildInput of other packages.
+  - DRI drivers are compiled into $drivers output, which is much bigger and
+    depends on LLVM. These should be searched at runtime in
+    "/run/opengl-driver{,-32}/lib/*" and so are kind-of impure (given by NixOS).
+    (I suppose on non-NixOS one would create the appropriate symlinks from there.)
+  - libOSMesa is in $osmesa (~4 MB)
+*/
+
+with stdenv.lib;
+
+if ! lists.elem stdenv.system platforms.mesaPlatforms then
+  throw "unsupported platform for Mesa"
+else
+
+let
+  branch = head (splitString "." version);
+  driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";
+
+in stdenv.mkDerivation {
+  name = "mesa-noglu-${version}";
+
+  src = fetchurl {
+    urls = [
+      "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
+      "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
+      "https://launchpad.net/mesa/trunk/${version}/+download/mesa-${version}.tar.xz"
+    ];
+    inherit sha256;
+  };
+
+  prePatch = "patchShebangs .";
+
+  # TODO:
+  #  revive ./dricore-gallium.patch when it gets ported (from Ubuntu), as it saved
+  #  ~35 MB in $drivers; watch https://launchpad.net/ubuntu/+source/mesa/+changelog
+  patches = [
+    ./glx_ro_text_segm.patch # fix for grsecurity/PaX
+    ./symlink-drivers.patch
+  ] ++ extraPatches;
+
+  postPatch = ''
+    substituteInPlace src/egl/main/egldriver.c \
+      --replace _EGL_DRIVER_SEARCH_DIR '"${driverLink}"'
+  '';
+
+  outputs = [ "out" "dev" "drivers" "osmesa" ];
+
+  # TODO: Figure out how to enable opencl without having a runtime dependency on clang
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--with-dri-driverdir=$(drivers)/lib/dri"
+    "--with-dri-searchpath=${driverLink}/lib/dri"
+    "--with-egl-platforms=x11,wayland,drm"
+  ]
+    ++ optionals (stdenv.system != "armv7l-linux") [
+      "--with-gallium-drivers=svga,i915,ilo,r300,r600,radeonsi,nouveau,freedreno,swrast"
+      "--with-dri-drivers=i915,i965,nouveau,radeon,r200,swrast"
+      ("--with-vulkan-drivers=intel,radeon")
+  ]
+    ++ [
+    (enableFeature enableTextureFloats "texture-float")
+    (enableFeature grsecEnabled "glx-rts")
+    (enableFeature stdenv.isLinux "dri3")
+    (enableFeature stdenv.isLinux "nine") # Direct3D in Wine
+    "--enable-dri"
+    "--enable-driglx-direct"
+    "--enable-gles1"
+    "--enable-gles2"
+    "--enable-glx"
+    "--enable-glx-tls"
+    "--enable-gallium-osmesa" # used by wine
+    "--enable-gallium-llvm"
+    "--enable-egl"
+    "--enable-xa" # used in vmware driver
+    "--enable-gbm"
+    "--enable-xvmc"
+    "--enable-vdpau"
+    "--enable-shared-glapi"
+    "--enable-sysfs"
+    "--enable-llvm-shared-libs"
+    "--enable-omx"
+    "--enable-va"
+    "--disable-opencl"
+  ];
+
+  nativeBuildInputs = [ pkgconfig file ];
+
+  propagatedBuildInputs = with xorg;
+    [ libXdamage libXxf86vm ]
+    ++ optional stdenv.isLinux libdrm;
+
+  buildInputs = with xorg; [
+    autoreconfHook intltool expat llvmPackages.llvm
+    glproto dri2proto dri3proto presentproto
+    libX11 libXext libxcb libXt libXfixes libxshmfence
+    libffi wayland libvdpau libelf libXvMC
+    libomxil-bellagio libva libpthreadstubs openssl/*or another sha1 provider*/
+    (python2.withPackages (ps: [ ps.Mako ]))
+  ] ++ (args.buildInputs or []);
+
+  enableParallelBuilding = true;
+  doCheck = false;
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+    "localstatedir=\${TMPDIR}"
+  ];
+
+  # TODO: probably not all .la files are completely fixed, but it shouldn't matter;
+  postInstall = ''
+    # move gallium-related stuff to $drivers, so $out doesn't depend on LLVM
+    mv -t "$drivers/lib/"    \
+      $out/lib/libXvMC*      \
+      $out/lib/d3d           \
+      $out/lib/vdpau         \
+      $out/lib/bellagio      \
+      $out/lib/libxatracker* \
+      $out/lib/libvulkan_*
+
+    # move share/vulkan/icd.d/
+    mv $out/share/ $drivers/
+
+    mv $out/lib/dri/* $drivers/lib/dri
+    rmdir "$out/lib/dri"
+
+    # move libOSMesa to $osmesa, as it's relatively big
+    mkdir -p {$osmesa,$drivers}/lib/
+    mv -t $osmesa/lib/ $out/lib/libOSMesa*
+
+    # now fix references in .la files
+    sed "/^libdir=/s,$out,$osmesa," -i $osmesa/lib/libOSMesa*.la
+
+    # set the default search path for DRI drivers; used e.g. by X server
+    substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace '$(drivers)' "${driverLink}"
+  '';
+
+  # TODO:
+  #  @vcunat isn't sure if drirc will be found when in $out/etc/;
+  #  check $out doesn't depend on llvm: builder failures are ignored
+  #  for some reason grep -qv '${llvmPackages.llvm}' -R "$out";
+  postFixup = ''
+    # add RPATH so the drivers can find the moved libgallium and libdricore9
+    # moved here to avoid problems with stripping patchelfed files
+    for lib in $drivers/lib/*.so* $drivers/lib/*/*.so*; do
+      if [[ ! -L "$lib" ]]; then
+        patchelf --set-rpath "$(patchelf --print-rpath $lib):$drivers/lib" "$lib"
+      fi
+    done
+  '';
+
+  passthru = { inherit libdrm version driverLink; };
+
+  meta = with stdenv.lib; {
+    description = "An open source implementation of OpenGL";
+    homepage = http://www.mesa3d.org/;
+    license = licenses.mit; # X11 variant, in most files
+    platforms = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ eduarrrd vcunat ];
+  };
+}
diff --git a/pkgs/development/libraries/mesa/vulkan-icd-paths.patch b/pkgs/development/libraries/mesa/vulkan-icd-paths.patch
new file mode 100644
index 000000000000..1ff795d291b2
--- /dev/null
+++ b/pkgs/development/libraries/mesa/vulkan-icd-paths.patch
@@ -0,0 +1,26 @@
+diff --git a/src/amd/vulkan/Makefile.am b/src/amd/vulkan/Makefile.am
+index c559a95..733fbaa 100644
+--- a/src/amd/vulkan/Makefile.am
++++ b/src/amd/vulkan/Makefile.am
+@@ -166,7 +166,7 @@ dev_icd.json : dev_icd.json.in
+ 
+ radeon_icd.@host_cpu@.json : radeon_icd.json.in
+ 	$(AM_V_GEN) $(SED) \
+-		-e "s#@install_libdir@#${libdir}#" \
++		-e "s#@install_libdir@#${drivers}/lib#" \
+ 		< $(srcdir)/radeon_icd.json.in > $@
+ 
+ include $(top_srcdir)/install-lib-links.mk
+diff --git a/src/intel/vulkan/Makefile.am b/src/intel/vulkan/Makefile.am
+index 4a7bb18..2dee07d 100644
+--- a/src/intel/vulkan/Makefile.am
++++ b/src/intel/vulkan/Makefile.am
+@@ -178,7 +178,7 @@ dev_icd.json : dev_icd.json.in
+ 
+ intel_icd.@host_cpu@.json : intel_icd.json.in
+ 	$(AM_V_GEN) $(SED) \
+-		-e "s#@install_libdir@#${libdir}#" \
++		-e "s#@install_libdir@#${drivers}/lib#" \
+ 		< $(srcdir)/intel_icd.json.in > $@
+ 
+ # Libvulkan with dummy gem. Used for unit tests.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d6c044724e9..d9dc14a19300 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8592,6 +8592,16 @@ in
 
   mesaSupported = lib.elem system lib.platforms.mesaPlatforms;
 
+  inherit (callPackage ../development/libraries/mesa {
+    # makes it slower, but during runtime we link against just mesa_drivers
+    # through /run/opengl-driver*, which is overriden according to config.grsecurity
+    grsecEnabled = true;
+    llvmPackages = llvmPackages_39;
+  })
+    mesa_13_0_2;
+
+  mesa_current = mesa_13_0_2;
+
   mesaDarwinOr = alternative: if stdenv.isDarwin
     then callPackage ../development/libraries/mesa-darwin {
       inherit (darwin.apple_sdk.frameworks) OpenGL;
@@ -8599,12 +8609,7 @@ in
       inherit (darwin) apple_sdk;
     }
     else alternative;
-  mesa_noglu = mesaDarwinOr (callPackage ../development/libraries/mesa {
-    # makes it slower, but during runtime we link against just mesa_drivers
-    # through /run/opengl-driver*, which is overriden according to config.grsecurity
-    grsecEnabled = true;
-    llvmPackages = llvmPackages_39;
-  });
+  mesa_noglu = mesaDarwinOr mesa_current;
   mesa_glu =  mesaDarwinOr (callPackage ../development/libraries/mesa-glu { });
   mesa_drivers = mesaDarwinOr (
     let mo = mesa_noglu.override {
