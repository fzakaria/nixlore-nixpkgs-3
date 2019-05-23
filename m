From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/80] Cross-compilation changes
Date: Thu, 23 May 2019 20:54:10 +0000
Message-ID: <61972.patch.458492cd62cd@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/458492cd62cd08f160ab7ea98448064637b7b310
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix           |  6 +--
 nixos/modules/config/system-path.nix          | 12 +++++-
 .../system/activation/activation-script.nix   |  4 +-
 nixos/modules/system/boot/stage-1.nix         |  2 +-
 pkgs/data/misc/shared-mime-info/default.nix   |  3 +-
 .../libraries/fontconfig/default.nix          |  3 +-
 .../libraries/fontconfig/make-fonts-conf.nix  |  3 +-
 .../libraries/freetype/default.nix            |  3 ++
 .../libraries/libassuan/default.nix           |  9 +++-
 .../libraries/libdevil/default.nix            |  8 ++--
 pkgs/development/libraries/libdrm/default.nix |  7 +++-
 .../development/libraries/libksba/default.nix |  5 ++-
 pkgs/development/libraries/mesa/default.nix   | 17 ++++----
 pkgs/development/libraries/nspr/default.nix   | 17 +++++++-
 pkgs/os-specific/linux/musl-utils/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 16 files changed, 117 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/os-specific/linux/musl-utils/default.nix

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 1ef5313d3fdd..c4dab8c34e3f 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -199,9 +199,6 @@ in
         # /etc/protocols: IP protocol numbers.
         "protocols".source  = pkgs.iana-etc + "/etc/protocols";
 
-        # /etc/rpc: RPC program numbers.
-        "rpc".source = pkgs.glibc.out + "/etc/rpc";
-
         # /etc/hosts: Hostname-to-IP mappings.
         "hosts".text =
           let oneToString = set : ip : ip + " " + concatStringsSep " " ( getAttr ip set );
@@ -251,6 +248,9 @@ in
         "resolv.conf".source = "${pkgs.systemd}/lib/systemd/resolv.conf";
       } // optionalAttrs (config.services.resolved.enable && dnsmasqResolve) {
         "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
+      } // optionalAttrs (!pkgs.stdenv.hostPlatform.isMusl) {
+        # /etc/rpc: RPC program numbers.
+        "rpc".source = pkgs.glibc.out + "/etc/rpc";
       };
 
       networking.proxy.envVars =
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index c07e19bd03c4..196820ff6d19 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,7 +19,9 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      pkgs.glibc # for ldd, getent
+      (if pkgs.stdenv.hostPlatform.isMusl
+       then pkgs.musl-utils
+       else pkgs.glibc) # for ldd, getent
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
@@ -65,6 +67,14 @@ in
         '';
       };
 
+      minimal = mkOption {
+        type = types.boolean;
+        default = false;
+        description = ''
+          Attempt to reduce the amount of built-in packages as much as possible
+        '';
+      };
+
       pathsToLink = mkOption {
         type = types.listOf types.str;
         # Note: We need `/lib' to be among `pathsToLink' for NSS modules
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index b1eaf0189562..9eaa70ff9fc2 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -21,7 +21,9 @@ let
     [ coreutils
       gnugrep
       findutils
-      glibc # needed for getent
+      (if pkgs.stdenv.hostPlatform.isMusl
+       then pkgs.musl-utils
+       else glibc) # needed for getent
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index f4cf9753c0a1..e7167999a6f8 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -147,7 +147,7 @@ let
       ${config.boot.initrd.extraUtilsCommands}
 
       # Copy ld manually since it isn't detected correctly
-      cp -pv ${pkgs.glibc.out}/lib/ld*.so.? $out/lib
+      cp -pv ${pkgs.stdenv.cc.libc.out}/lib/ld*.so.? $out/lib
 
       # Copy all of the needed libraries
       find $out/bin $out/lib -type f | while read BIN; do
diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index f1df81f2db41..38db28d08bc4 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -11,8 +11,9 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pkgconfig gettext intltool perl perlXMLParser libxml2 glib
+    pkgconfig gettext intltool perl perlXMLParser
   ];
+  buildInputs = [  libxml2 glib ];
 
   meta = with stdenv.lib; {
     inherit version;
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 1a028526726c..e9ca1d5a3ffd 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -1,5 +1,6 @@
 { stdenv, substituteAll, fetchurl
 , pkgconfig, freetype, expat, libxslt, gperf, dejavu_fonts
+, buildPackages
 }:
 
 /** Font configuration scheme
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     cd "$out/etc/fonts"
-    "${libxslt.bin}/bin/xsltproc" --stringparam fontDirectories "${dejavu_fonts.minimal}" \
+    ${buildPackages.libxslt}/bin/xsltproc --stringparam fontDirectories "${dejavu_fonts.minimal}" \
       --stringparam fontconfigConfigVersion "${configVersion}" \
       --path $out/share/xml/fontconfig \
       ${./make-fonts-conf.xsl} $out/etc/fonts/fonts.conf \
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index 3cd4a894b37f..8477e4ebc762 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -2,7 +2,8 @@
 
 runCommand "fonts.conf"
   {
-    buildInputs = [ libxslt fontconfig ];
+    buildInputs = [ fontconfig ];
+    nativeBuildInputs = [ libxslt ];
     # Add a default font for non-nixos systems, <1MB and in nixos defaults.
     fontDirectories = fontDirectories ++ [ dejavu_fonts.minimal ];
   }
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index fce052aeb223..b01dc8563441 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl
 , pkgconfig, which, makeWrapper
 , zlib, bzip2, libpng, gnumake, glib
+, buildPackages
 
 , # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -40,6 +41,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig which makeWrapper ]
     # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
     ++ optional (!stdenv.isLinux) gnumake;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   patches =
     [ ./enable-table-validation.patch
@@ -52,6 +54,7 @@ in stdenv.mkDerivation rec {
 
   # The asm for armel is written with the 'asm' keyword.
   CFLAGS = optionalString stdenv.isAarch32 "-std=gnu99";
+  CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/libassuan/default.nix b/pkgs/development/libraries/libassuan/default.nix
index 91ceb959779e..165de64cdd08 100644
--- a/pkgs/development/libraries/libassuan/default.nix
+++ b/pkgs/development/libraries/libassuan/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, gettext, pth, libgpgerror }:
+{ fetchurl, stdenv, gettext, pth, libgpgerror, buildPackages }:
 
 stdenv.mkDerivation rec {
   name = "libassuan-2.5.1";
@@ -10,11 +10,16 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "info" ];
   outputBin = "dev"; # libassuan-config
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  buildInputs = [ libgpgerror pth gettext];
+  buildInputs = [ libgpgerror pth gettext ];
 
   doCheck = true;
 
+  configureFlags = [
+    "--with-libgpg-error-prefix=${libgpgerror.dev}"
+  ];
+
   # Make sure includes are fixed for callers who don't use libassuan-config
   postInstall = ''
     sed -i 's,#include <gpg-error.h>,#include "${libgpgerror.dev}/include/gpg-error.h",g' $dev/include/assuan.h
diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index 78e7490cd992..427c3b9528c7 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, libjpeg, libpng, libmng, lcms1, libtiff, openexr, libGL
-, libX11, pkgconfig, OpenGL
+{ stdenv, fetchurl, libjpeg, libpng, libmng, lcms1, libtiff, openexr, libGL ? null
+, libX11 ? null, pkgconfig, OpenGL
 }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  buildInputs = [ libjpeg libpng libmng lcms1 libtiff openexr libGL libX11 ]
+  buildInputs = [ libjpeg libpng libmng lcms1 libtiff openexr ]
+    ++ stdenv.lib.optional (!(builtins.isNull libGL)) [ libGL ]
+    ++ stdenv.lib.optional (!(builtins.isNull libX11)) [ libX11 ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ OpenGL ];
   nativeBuildInputs = [ pkgconfig ];
 
diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index 761216f420bb..1ef7c6048e4a 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, libpthreadstubs, libpciaccess, valgrind-light }:
+{ stdenv, fetchurl, pkgconfig, libpthreadstubs, libpciaccess, valgrind-light,
+  testsSupport ? false }:
 
 stdenv.mkDerivation rec {
   name = "libdrm-2.4.94";
@@ -11,9 +12,11 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "bin" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libpthreadstubs libpciaccess valgrind-light ];
+  buildInputs = [ libpthreadstubs libpciaccess ] ++ stdenv.lib.optional testsSupport valgrind-light;
     # libdrm as of 2.4.70 does not actually do anything with udev.
 
+  doCheck = testsSupport;
+
   patches = stdenv.lib.optional stdenv.isDarwin ./libdrm-apple.patch;
 
   postPatch = ''
diff --git a/pkgs/development/libraries/libksba/default.nix b/pkgs/development/libraries/libksba/default.nix
index 0611e0e57e7b..45f745261395 100644
--- a/pkgs/development/libraries/libksba/default.nix
+++ b/pkgs/development/libraries/libksba/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, gettext, libgpgerror }:
+{ stdenv, fetchurl, gettext, libgpgerror, buildPackages }:
 
 stdenv.mkDerivation rec {
   name = "libksba-1.3.5";
@@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gettext ];
   propagatedBuildInputs = [ libgpgerror ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  configureFlags = [ "--with-gpg-error-prefix=${libgpgerror.dev}" ];
 
   postInstall = ''
     mkdir -p $dev/bin
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index ff45162c5a89..74a2e6b331db 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -4,7 +4,7 @@
 , llvmPackages, libffi, libomxil-bellagio, libva-minimal
 , libelf, libvdpau, valgrind-light, python2
 , libglvnd
-, enableRadv ? true
+, enableRadv ? true, enableLLVM ? true, enableValgrindHints ? true
 , galliumDrivers ? null
 , driDrivers ? null
 , vulkanDrivers ? null
@@ -116,22 +116,23 @@ let self = stdenv.mkDerivation {
     "--enable-driglx-direct"
     "--enable-gles1"
     "--enable-gles2"
-    "--enable-glx"
+    (enableFeature (elem "x11" eglPlatforms) "--enable-glx")
     # https://bugs.freedesktop.org/show_bug.cgi?id=35268
     (enableFeature (!stdenv.hostPlatform.isMusl) "glx-tls")
     # used by wine
     (enableFeature (elem "swrast" galliumDrivers) "gallium-osmesa")
-    "--enable-llvm"
     (enableFeature stdenv.isLinux "egl")
     (enableFeature stdenv.isLinux "xa") # used in vmware driver
     (enableFeature stdenv.isLinux "gbm")
     "--enable-xvmc"
     "--enable-vdpau"
     "--enable-shared-glapi"
-    "--enable-llvm-shared-libs"
     (enableFeature stdenv.isLinux "omx-bellagio")
     (enableFeature stdenv.isLinux "va")
     "--disable-opencl"
+  ] ++ optionals enableLLVM [
+    "--enable-llvm"
+    "--enable-llvm-shared-libs"
   ];
 
   nativeBuildInputs = [ autoreconfHook intltool pkgconfig file ];
@@ -142,14 +143,16 @@ let self = stdenv.mkDerivation {
     ++ optionals stdenv.isDarwin [ OpenGL Xplugin ];
 
   buildInputs = with xorg; [
-    expat llvmPackages.llvm libglvnd
+    expat libglvnd
     glproto dri2proto dri3proto presentproto
     libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
     libffi libvdpau libelf libXvMC
     libpthreadstubs openssl/*or another sha1 provider*/
-    valgrind-light python2 python2.pkgs.Mako
+    python2 python2.pkgs.Mako
   ] ++ lib.optionals stdenv.isLinux [ wayland wayland-protocols
-                                      libomxil-bellagio libva-minimal ];
+                                      libomxil-bellagio libva-minimal ]
+    ++ lib.optional enableLLVM [ llvmPackages.llvm ]
+    ++ lib.optional enableValgrindHints [ valgrind-light ];
 
   enableParallelBuilding = true;
   doCheck = false;
diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
index 9cb7d701b9da..8b94725a5c50 100644
--- a/pkgs/development/libraries/nspr/default.nix
+++ b/pkgs/development/libraries/nspr/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl
+{ stdenv, fetchurl, autoreconfHook, buildPackages
 , CoreServices ? null }:
 
 let version = "4.20"; in
@@ -13,6 +13,7 @@ stdenv.mkDerivation {
 
   outputs = [ "out" "dev" ];
   outputBin = "dev";
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   preConfigure = ''
     cd nspr
@@ -21,17 +22,31 @@ stdenv.mkDerivation {
     substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
   '';
 
+  preAutoreconf = ''
+    ls
+    cd nspr
+  '';
+
+  postAutoreconf = "cd ..";
+
+  # NSPR uses a non-standard host/build/target convention
   configureFlags = [
     "--enable-optimize"
     "--disable-debug"
+    "--host=${stdenv.buildPlatform.config}"
+    "--build=${stdenv.hostPlatform.config}"
+    "--target=${stdenv.targetPlatform.config}"
   ] ++ stdenv.lib.optional stdenv.is64bit "--enable-64bit";
 
+  configurePlatforms = [];
+
   postInstall = ''
     find $out -name "*.a" -delete
     moveToOutput share "$dev" # just aclocal
   '';
 
   buildInputs = [] ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
+  nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/os-specific/linux/musl-utils/default.nix b/pkgs/os-specific/linux/musl-utils/default.nix
new file mode 100644
index 000000000000..f2ce9b2e3df0
--- /dev/null
+++ b/pkgs/os-specific/linux/musl-utils/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, musl, ... }:
+
+with lib;
+
+let
+  getent_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getent.c;
+    sha256 = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
+  };
+
+  getconf_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getconf.c;
+    sha256 = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
+  };
+
+  iconv_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/iconv.c;
+    sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
+  };
+
+in stdenv.mkDerivation rec {
+  name = "musl-utils-${version}";
+  version = "1.1.20";
+
+  buildInputs = [ musl ];
+
+  unpackPhase = "true";
+
+  buildPhase = ''
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getent_c} -o getent
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getconf_c} -o getconf
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${iconv_c} -o iconv
+  '';
+
+  installPhase = ''
+     mkdir -p $out/bin
+     cp getent $out/bin/getent
+     cp getconf $out/bin/getconf
+     cp iconv $out/bin/iconv
+     ln -s ${musl}/lib/libc.so $out/bin/ldd
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 010532e7b5b7..d62102dfc784 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14581,6 +14581,7 @@ with pkgs;
   multipath-tools = callPackage ../os-specific/linux/multipath-tools { };
 
   musl = callPackage ../os-specific/linux/musl { };
+  musl-utils = callPackage ../os-specific/linux/musl-utils { };
 
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
