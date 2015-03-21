From: "Martin Sturm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add alsa-tools
Date: Sat, 21 Mar 2015 17:51:40 +0000
Message-ID: <6922.patch.372e99bd2af1@nixpkgs.nixlore.dev>
In-Reply-To: <6922@nixpkgs.nixlore.dev>
References: <6922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6922/commits/372e99bd2af15f5b58863459ad1447efb61510bc
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 76 +++++++++++++++++++
 .../hdajacksensetest_gitcompile.patch         | 13 ++++
 .../linux/alsa-tools/ld10k1_libtool.patch     |  9 +++
 .../linux/alsa-tools/qlo10k1_find_macro.patch | 11 +++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 111 insertions(+)
 create mode 100644 pkgs/os-specific/linux/alsa-tools/default.nix
 create mode 100644 pkgs/os-specific/linux/alsa-tools/hdajacksensetest_gitcompile.patch
 create mode 100644 pkgs/os-specific/linux/alsa-tools/ld10k1_libtool.patch
 create mode 100644 pkgs/os-specific/linux/alsa-tools/qlo10k1_find_macro.patch

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
new file mode 100644
index 000000000000..e748b43243b4
--- /dev/null
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -0,0 +1,76 @@
+{ stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  alsaLib,
+  pkgconfig,
+  gtk2,
+  gtk3,
+  fltk13,
+  qt3,
+  perl,
+  python,
+  pygobject,
+  pygtk,
+  pyalsa,
+  makeWrapper,
+  libtool,
+  alsa-firmware
+}:
+
+stdenv.mkDerivation rec {
+  name = "alsa-tools-1.0.29";
+
+  src = fetchurl {
+    url = "ftp://ftp.alsa-project.org/pub/tools/alsa-tools-1.0.29.tar.bz2";
+    sha256 = "94abf0ab5a73f0710c70d4fb3dc1003af5bae2d2ed721d59d245b41ad0f2fbd1";
+  };
+
+  buildInputs = [
+    autoconf automake alsaLib pkgconfig gtk2 gtk3 fltk13 qt3 perl python
+    pygobject pygtk pyalsa makeWrapper libtool
+  ];
+
+  GITCOMPILE_ARGS="--prefix= ";
+  GITCOMPILE_NO_MAKE=1;
+
+  automakeVersion = (builtins.parseDrvName automake.name).version;
+  automakeMajorVersion = stdenv.lib.concatStringsSep "."
+    (stdenv.lib.take 2 (stdenv.lib.splitString "." automakeVersion));
+  AUTOMAKE_DIR="${automake}/share/automake-${automakeMajorVersion}";
+
+  phases = [ "unpackPhase" "patchPhase" "buildPhase" "installPhase" "fixupPhase" ];
+
+  patchPhase = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -DDATAPATH=\"${alsa-firmware}/lib/firmware\"";
+    patch -p0 < ${./ld10k1_libtool.patch}
+    patch -p0 < ${./qlo10k1_find_macro.patch}
+    patch -p0 < ${./hdajacksensetest_gitcompile.patch}
+    chmod u+x hdajacksensetest/gitcompile
+    patchShebangs .
+
+    # prevent seq/sbiload/gitcompile from being evaluated more than once
+    pushd seq
+    rm gitcompile; touch gitcompile; chmod u+x gitcompile;
+    popd
+
+    sed -i 's,"$CONFIGURE_ARGS","$(CONFIGURE_ARGS)",' Makefile
+  '';
+
+  installPhase = "make DESTDIR=$out install";
+
+  fixupPhase = ''
+    sed -i "s,/bin/lo10k1,$out/bin/lo10k1,g" $out/bin/init_{audigy,audigy_eq10,live}
+    sed -i "s,bindir=/bin,bindir=$out/bin," $out/bin/init_live
+    wrapProgram $out/bin/hwmixvolume --prefix PYTHONPATH : $PYTHONPATH
+    mv $out/sbin/* $out/bin
+    patchShebangs $out
+  '';
+
+  meta = {
+    homepage = http://www.alsa-project.org/;
+    description = "ALSA Tools contains advanced tools for certain sound cards";
+    platforms = stdenv.lib.platforms.linux;
+    license = with stdenv.lib.licenses; [ gpl2Plus gpl2 free ];
+  };
+}
diff --git a/pkgs/os-specific/linux/alsa-tools/hdajacksensetest_gitcompile.patch b/pkgs/os-specific/linux/alsa-tools/hdajacksensetest_gitcompile.patch
new file mode 100644
index 000000000000..8f675a2bfe87
--- /dev/null
+++ b/pkgs/os-specific/linux/alsa-tools/hdajacksensetest_gitcompile.patch
@@ -0,0 +1,13 @@
+--- hdajacksensetest/gitcompile.orig	1970-01-01 00:00:00.000000000 +0000
++++ hdajacksensetest/gitcompile	2015-04-09 17:56:37.960007006 +0000
+@@ -0,0 +1,10 @@
++#!/bin/bash
++
++aclocal $ACLOCAL_FLAGS || exit 1
++automake --add-missing || exit 1
++autoconf || exit 1
++echo "./configure $@"
++./configure $@ || exit 1
++if test -z "$GITCOMPILE_NO_MAKE"; then
++  make || exit 1
++fi
diff --git a/pkgs/os-specific/linux/alsa-tools/ld10k1_libtool.patch b/pkgs/os-specific/linux/alsa-tools/ld10k1_libtool.patch
new file mode 100644
index 000000000000..275128d05368
--- /dev/null
+++ b/pkgs/os-specific/linux/alsa-tools/ld10k1_libtool.patch
@@ -0,0 +1,9 @@
+--- ld10k1/gitcompile.orig	2015-04-09 16:08:26.502714229 +0000
++++ ld10k1/gitcompile	2015-04-09 16:08:40.123096202 +0000
+@@ -1,5 +1,6 @@
+ #!/bin/bash
+ 
++libtoolize --force
+ autoreconf -fi || exit 1
+ export CFLAGS='-O2 -Wall -pipe -g'
+ echo "CFLAGS=$CFLAGS"
diff --git a/pkgs/os-specific/linux/alsa-tools/qlo10k1_find_macro.patch b/pkgs/os-specific/linux/alsa-tools/qlo10k1_find_macro.patch
new file mode 100644
index 000000000000..fe9ba606ed64
--- /dev/null
+++ b/pkgs/os-specific/linux/alsa-tools/qlo10k1_find_macro.patch
@@ -0,0 +1,11 @@
+--- qlo10k1/configure.ac.orig	2015-04-09 16:38:48.653654110 +0000
++++ qlo10k1/configure.ac	2015-04-09 16:40:28.472401012 +0000
+@@ -1,7 +1,7 @@
+ AC_INIT(qlo10k1, 0.1.2p1)
+ AM_INIT_AUTOMAKE
+ AM_MAINTAINER_MODE([enable])
+-AC_CONFIG_MACRO_DIR([m4])
++AC_CONFIG_MACRO_DIRS([m4 ../ld10k1])
+ AC_CONFIG_HEADERS(config.h)
+ AC_PROG_CXX
+ AC_PROG_LD
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85eebc2aea1f..fa1bd796572a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8728,6 +8728,8 @@ let
 
   alsa-firmware = callPackage ../os-specific/linux/alsa-firmware { };
 
+  alsa-tools = callPackage ../os-specific/linux/alsa-tools { };
+
   alsaLib = callPackage ../os-specific/linux/alsa-lib { };
 
   alsaPlugins = callPackage ../os-specific/linux/alsa-plugins {
