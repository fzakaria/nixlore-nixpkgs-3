From: "Jose San Leandro" <jose.sanleandro@osoco.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/83] Support for Pharo7 and Pharo8 in 64bits. Removed support for 32b until further testing, since it is currently broken (segfaults)
Date: Wed, 06 Mar 2019 07:43:33 +0000
Message-ID: <56935.patch.29aef0631456@nixpkgs.nixlore.dev>
In-Reply-To: <56935@nixpkgs.nixlore.dev>
References: <56935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56935/commits/29aef0631456904d82dddeb0b336dec1aabb01f9
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmoz2d/default.nix            |  95 +++++++++++++
 .../libraries/libmoz2d/sedm4.patch            |  21 +++
 ...c-Remove-warning-about-thread-priori.patch |  81 +++++++++++
 pkgs/development/pharo/vm/build-vm-legacy.nix |   4 +-
 pkgs/development/pharo/vm/build-vm.nix        | 134 +++++++++++-------
 pkgs/development/pharo/vm/default.nix         |   9 +-
 pkgs/development/pharo/vm/vms.nix             |  79 ++++++-----
 pkgs/top-level/all-packages.nix               |   2 +
 8 files changed, 324 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/development/libraries/libmoz2d/default.nix
 create mode 100644 pkgs/development/libraries/libmoz2d/sedm4.patch
 create mode 100644 pkgs/development/pharo/vm/0001-sqUnixHeartbeat.c-Remove-warning-about-thread-priori.patch

diff --git a/pkgs/development/libraries/libmoz2d/default.nix b/pkgs/development/libraries/libmoz2d/default.nix
new file mode 100644
index 000000000000..1c9f4fbb9a06
--- /dev/null
+++ b/pkgs/development/libraries/libmoz2d/default.nix
@@ -0,0 +1,95 @@
+# Moz2D package for the Firefox graphics routines.
+{ atk
+, autoconf213
+, cairo
+, cmake
+, fetchurl
+, fetchFromGitHub
+, fontconfig
+, freetype
+, gcc5
+, gdk_pixbuf
+, glib
+, gnome2
+, gtk3
+, gtk3-x11
+, gtk2
+, libGL
+, libpulseaudio
+, nodejs
+, pango
+, perl
+, pkgconfig
+, python
+, stdenv
+, unzip
+, which
+, xorg
+, yasm
+, zip
+, ...}:
+
+with stdenv;
+
+let
+  firefox-file = "FIREFOX_AURORA_52_BASE.tar.gz";
+  firefox-src = fetchurl {
+    url = "https://hg.mozilla.org/mozilla-central/archive/${firefox-file}";
+    sha256 = "10iz6gvxqzxkyp6jy6ri5lwag7rzi6928xw20j7qjssv63jll0ks";
+  };
+  moz2darch = if stdenv.is64bit then "x86_64" else "i686";
+in
+
+mkDerivation {
+  name = "libmoz2d";
+  src = fetchFromGitHub {
+    owner = "syrel";
+    repo = "Moz2D";
+    rev = "e8fc5f8e979c1c8f472e80b28942a627d2af1808";
+    sha256 = "1qbz4sv1sy57mj0m290lw18zhlpqvf825m5nqglj5hh02401vj8n";
+  };
+  enableParallelBuilding = true;
+  buildPhase = ''
+    # Build script will detect the source archive by filename
+    cp ${firefox-src} ${firefox-file}
+    # Fix for build issue https://bugzilla.mozilla.org/show_bug.cgi?id=1329272
+    cp ${./sedm4.patch} patches/sedm4.patch
+    # cmake available during build (but not used for this derivation)
+    PATH=$PATH:${cmake}/bin
+    sh ./build.sh --arch ${moz2darch}
+    mkdir -p $out/lib
+    # Prevent runtime error due to depending on both gtk2 and gtk3
+    patchelf --debug --remove-needed libgtk-3.so.0 build/libMoz2D.so
+    cp build/libMoz2D.so $out/lib/
+  '';
+  nativeBuildInputs = [
+    atk
+    autoconf213
+    cairo
+    fontconfig
+    freetype
+    gcc5
+    gdk_pixbuf
+    glib
+    gnome2.GConf
+    gtk3
+    gtk3-x11
+    gtk2
+    libGL
+    libpulseaudio
+    nodejs
+    pango
+    perl
+    pkgconfig
+    python
+    unzip
+    which
+    xorg.libX11
+    xorg.libXext
+    xorg.libXrender
+    xorg.libXt
+    xorg.libxcb
+    yasm
+    zip
+  ];
+}
diff --git a/pkgs/development/libraries/libmoz2d/sedm4.patch b/pkgs/development/libraries/libmoz2d/sedm4.patch
new file mode 100644
index 000000000000..fe87dced9a7d
--- /dev/null
+++ b/pkgs/development/libraries/libmoz2d/sedm4.patch
@@ -0,0 +1,21 @@
+--- build/autoconf/icu.m4
++++ build-patched/autoconf/icu.m4
+@@ -64,17 +64,17 @@ if test -n "$USE_ICU"; then
+     icudir="$_topsrcdir/intl/icu/source"
+     if test ! -d "$icudir"; then
+         icudir="$_topsrcdir/../../intl/icu/source"
+         if test ! -d "$icudir"; then
+             AC_MSG_ERROR([Cannot find the ICU directory])
+         fi
+     fi
+ 
+-    version=`sed -n 's/^[[:space:]]*#[[:space:]]*define[[:space:]][[:space:]]*U_ICU_VERSION_MAJOR_NUM[[:space:]][[:space:]]*\([0-9][0-9]*\)[[:space:]]*$/\1/p' "$icudir/common/unicode/uvernum.h"`
++    version=`sed -n 's/^[[[:space:]]]*#[[:space:]]*define[[:space:]][[:space:]]*U_ICU_VERSION_MAJOR_NUM[[:space:]][[:space:]]*\([0-9][0-9]*\)[[:space:]]*$/\1/p' "$icudir/common/unicode/uvernum.h"`
+     if test x"$version" = x; then
+        AC_MSG_ERROR([cannot determine icu version number from uvernum.h header file $lineno])
+     fi
+     MOZ_ICU_VERSION="$version"
+ 
+     # TODO: the l is actually endian-dependent
+     # We could make this set as 'l' or 'b' for little or big, respectively,
+     # but we'd need to check in a big-endian version of the file.
diff --git a/pkgs/development/pharo/vm/0001-sqUnixHeartbeat.c-Remove-warning-about-thread-priori.patch b/pkgs/development/pharo/vm/0001-sqUnixHeartbeat.c-Remove-warning-about-thread-priori.patch
new file mode 100644
index 000000000000..d4de83e1f496
--- /dev/null
+++ b/pkgs/development/pharo/vm/0001-sqUnixHeartbeat.c-Remove-warning-about-thread-priori.patch
@@ -0,0 +1,81 @@
+From 69577e4ad5547695671f27a70f23a74252460e94 Mon Sep 17 00:00:00 2001
+From: Luke Gorrie <luke@snabb.co>
+Date: Tue, 18 Jul 2017 08:32:39 +0000
+Subject: [PATCH] sqUnixHeartbeat.c: Remove warning about thread priorities
+
+The default behavior is to print a loud warning about thread
+priorities and ask the user to update the Linux kernel configuration
+to allow Squeak a higher-priority thread.
+
+    pthread_setschedparam failed: Operation not permitted
+    This VM uses a separate heartbeat thread to update its internal clock
+    and handle events.  For best operation, this thread should run at a
+    higher priority, however the VM was unable to change the priority.  The
+    effect is that heavily loaded systems may experience some latency
+    issues.  If this occurs, please create the appropriate configuration
+    file in /etc/security/limits.d/ as shown below:
+
+    cat <<END | sudo tee /etc/security/limits.d/pharo.conf
+    *      hard    rtprio  2
+    *      soft    rtprio  2
+    END
+
+    and report to the pharo mailing list whether this improves behaviour.
+
+    You will need to log out and log back in for the limits to take effect.
+    For more information please see
+    https://github.com/OpenSmalltalk/opensmalltalk-vm/releases/tag/r3732#linux
+
+I am removing this message for a combination of reasons:
+
+- Is there really a problem? How to demonstrate it?
+- Is this really a solution? How to demonstrate it?
+- Is there potential for unintended system-wide consequences?
+- Could we _lower_ the prio of the main thread instead?
+- No option to suppress this message if you don't want to see it?
+
+Generally I am skeptical that Linux needs any scheduler tweaks for
+~millisecond response time (that's not very tight) and if the system
+really _is_ overloaded then I don't think it's safe to assume the user
+wants Pharo to clobber all the other work.
+
+The printed instructions are also distro-specific and won't work on
+NixOS, which makes it all the more bothersome to see that message
+every single time Pharo is started, and in all log files, etc...
+---
+ platforms/unix/vm/sqUnixHeartbeat.c | 19 -------------------
+ 1 file changed, 19 deletions(-)
+
+diff --git a/platforms/unix/vm/sqUnixHeartbeat.c b/platforms/unix/vm/sqUnixHeartbeat.c
+index 7ceef06..4f1b0f1 100644
+--- a/platforms/unix/vm/sqUnixHeartbeat.c
++++ b/platforms/unix/vm/sqUnixHeartbeat.c
+@@ -320,25 +320,6 @@ beatStateMachine(void *careLess)
+ #else
+ # define VMNAME "squeak"
+ #endif
+-        fprintf(stderr, "This VM uses a separate heartbeat thread to update its internal clock\n");
+-        fprintf(stderr, "and handle events.  For best operation, this thread should run at a\n");
+-        fprintf(stderr, "higher priority, however the VM was unable to change the priority.  The\n");
+-        fprintf(stderr, "effect is that heavily loaded systems may experience some latency\n");
+-        fprintf(stderr, "issues.  If this occurs, please create the appropriate configuration\n");
+-        fprintf(stderr, "file in /etc/security/limits.d/ as shown below:\n\n");
+-        fprintf(stderr, "cat <<END | sudo tee /etc/security/limits.d/%s.conf\n", VMNAME);
+-        fprintf(stderr, "*      hard    rtprio  2\n");
+-        fprintf(stderr, "*      soft    rtprio  2\n");
+-        fprintf(stderr, "END\n");
+-        fprintf(stderr, "\nand report to the %s mailing list whether this improves behaviour.\n", VMNAME);
+-        fprintf(stderr, "\nYou will need to log out and log back in for the limits to take effect.\n");
+-        fprintf(stderr, "For more information please see\n");
+-        fprintf(stderr, "https://github.com/OpenSmalltalk/opensmalltalk-vm/releases/tag/r3732#linux\n");
+-        // exit(errno);
+-		// The VM may have issues with clock jitter due to the heartbeat thread
+-		// not running at elevated priority. An exit may be appropriate in some
+-		// cases, but for most users the above warning is sufficient.
+-		// exit(errno);
+ 	}
+ 	beatState = active;
+ 	while (beatState != condemned) {
+-- 
+2.5.2
+
diff --git a/pkgs/development/pharo/vm/build-vm-legacy.nix b/pkgs/development/pharo/vm/build-vm-legacy.nix
index f2fd6eebd56e..75ef870b8a1b 100644
--- a/pkgs/development/pharo/vm/build-vm-legacy.nix
+++ b/pkgs/development/pharo/vm/build-vm-legacy.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, libGLU_combined, freetype, xorg, alsaLib, cairo, libuuid, makeWrapper, ... }:
+{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc5, libGLU_combined, freetype, xorg, alsaLib, cairo, libuuid, makeWrapper, ... }:
 
 { name, src, ... }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   '';
 
   LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ cairo libGLU_combined freetype openssl libuuid alsaLib xorg.libICE xorg.libSM ];
-  nativeBuildInputs = [ unzip cmake gcc makeWrapper ];
+  nativeBuildInputs = [ unzip cmake gcc5 makeWrapper ];
   buildInputs = [ bash glibc openssl libGLU_combined freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
 
   meta = {
diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 47773c209545..06551d169b57 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -1,34 +1,88 @@
-{ stdenv
-, fetchurl
+{ alsaLib
+, autoreconfHook
 , bash
-, unzip
+, cairo
+, fetchFromGitHub
+, fetchurl
+, file
+, fontconfig
+, freetype
+, gcc5
+, gdk_pixbuf
+, glib
 , glibc
-, openssl
-, libgit2
+, gtk3-x11
+, lib
 , libGLU_combined
-, freetype
-, xorg
-, alsaLib
-, cairo
+, libgit2
+, libmoz2d
+, libpng
+, libpulseaudio
+, libssh2
 , libuuid
-, autoreconfHook
-, gcc48
+, libxcb
+, libXext
+, libXv
+, openssl
+, pangox_compat
+, pixman
+, runCommand
 , runtimeShell
+, SDL2
+, squeak
+, stdenv
+, unzip
+, xlibs
+, xorg
 , ... }:
 
 { name, src, version, source-date, source-url, ... }:
 
+let libs = [
+  alsaLib
+  cairo
+  file
+  fontconfig
+  freetype
+  gcc5
+  gdk_pixbuf
+  glib
+  gtk3-x11
+  libGLU_combined
+  libgit2
+  libmoz2d
+  libpng
+  libssh2
+  libuuid
+  openssl
+  pangox_compat
+  pixman
+  SDL2
+  xlibs.libXrender
+  xlibs.libxcb
+  xlibs.libXext
+  xlibs.libXv
+  xorg.libICE
+  xorg.libSM
+  xorg.libXcursor
+]; in
+
 # Build the Pharo VM
 stdenv.mkDerivation rec {
-  inherit name src;
+  inherit name src source-date source-url version;
 
   # Command line invocation name.
   # Distinct name for 64-bit builds because they only work with 64-bit images.
   cmd = if stdenv.is64bit then "pharo-spur64" else "pharo-spur";
 
+  patches = [
+    ./0001-sqUnixHeartbeat.c-Remove-warning-about-thread-priori.patch
+  ];
+
   # Choose desired VM sources. Separate for 32-bit and 64-bit VM.
   # (Could extent to building more VM variants e.g. SpurV3, Sista, etc.)
   vm = if stdenv.is64bit then "spur64src" else "spursrc";
+  archbits = if stdenv.is64bit then "64" else "32";
 
   # Choose target platform name in the format used by the vm.
   flavor =
@@ -42,9 +96,7 @@ stdenv.mkDerivation rec {
   pharo-share = import ./share.nix { inherit stdenv fetchurl unzip; };
 
   # Note: -fPIC causes the VM to segfault.
-  hardeningDisable = [ "format" "pic"
-                       # while the VM depends on <= gcc48:
-                       "stackprotector" ];
+  hardeningDisable = [ "format" "pic" "stackprotector" ];
 
   # Regenerate the configure script.
   # Unnecessary? But the build breaks without this.
@@ -57,10 +109,11 @@ stdenv.mkDerivation rec {
   # Configure with options modeled on the 'mvm' build script from the vm.
   configureScript = "platforms/unix/config/configure";
   configureFlags = [ "--without-npsqueak"
-                     "--with-vmversion=5.0"
+#                     "--with-vmversion=5.0"
                      "--with-src=${vm}" ];
-  CFLAGS = "-DPharoVM -DIMMUTABILITY=1 -msse2 -D_GNU_SOURCE -DCOGMTVM=0 -g -O2 -DNDEBUG -DDEBUGVM=0";
+  CFLAGS = "-DPharoVM -m${archbits} -DIMMUTABILITY=1 -msse2 -D_GNU_SOURCE -DCOGMTVM=0 -g -O2 -DNDEBUG";
   LDFLAGS = "-Wl,-z,now";
+  dontStrip = true;
 
   # VM sources require some patching before build.
   prePatch = ''
@@ -72,6 +125,7 @@ stdenv.mkDerivation rec {
            -e 's!\$Rev\$!$Rev: ${version} $!' \
            -e 's!\$URL\$!$URL: ${source-url} $!' \
            platforms/Cross/vm/sqSCCSVersion.h
+    sed -i "s!/usr/bin/file!${file}/bin/file!g" ${configureScript}
   '';
 
   # Note: --with-vmcfg configure option is broken so copy plugin specs to ./
@@ -81,38 +135,22 @@ stdenv.mkDerivation rec {
 
   # (No special build phase.)
 
-  installPhase = let
-    libs = [
-      cairo
-      libgit2
-      libGLU_combined
-      freetype
-      openssl
-      libuuid
-      alsaLib
-      xorg.libICE
-      xorg.libSM
-    ];
-  in ''
+  installPhase = ''
     # Install in working directory and then copy
     make install-squeak install-plugins prefix=$(pwd)/products
-
     # Copy binaries & rename from 'squeak' to 'pharo'
     mkdir -p "$out"
     cp products/lib/squeak/5.0-*/squeak "$out/pharo"
     cp -r products/lib/squeak/5.0-*/*.so "$out"
     ln -s "${pharo-share}/lib/"*.sources "$out"
-
     # Create a shell script to run the VM in the proper environment.
     #
     # These wrapper puts all relevant libraries into the
     # LD_LIBRARY_PATH. This is important because various C code in the VM
     # and Smalltalk code in the image will search for them there.
     mkdir -p "$out/bin"
-
     # Note: include ELF rpath in LD_LIBRARY_PATH for finding libc.
     libs=$out:$(patchelf --print-rpath "$out/pharo"):${stdenv.lib.makeLibraryPath libs}
-
     # Create the script
     cat > "$out/bin/${cmd}" <<EOF
     #!${runtimeShell}
@@ -121,34 +159,18 @@ stdenv.mkDerivation rec {
     EOF
     chmod +x "$out/bin/${cmd}"
     ln -s ${libgit2}/lib/libgit2.so* "$out/"
+    patchelf --set-rpath $(patchelf --print-rpath "$out/pharo"):${libmoz2d}/lib $out/pharo
   '';
 
   enableParallelBuilding = true;
 
-  # gcc 4.8 used for the build:
-  #
-  # gcc5 crashes during compilation; gcc >= 4.9 produces a
-  # binary that crashes when forking a child process. See:
-  # http://forum.world.st/OSProcess-fork-issue-with-Debian-built-VM-td4947326.html
-  #
-  # (stack protection is disabled above for gcc 4.8 compatibility.)
-  nativeBuildInputs = [ autoreconfHook ];
+#  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     bash
-    unzip
     glibc
-    openssl
-    gcc48
-    libGLU_combined
-    freetype
-    xorg.libX11
-    xorg.libICE
-    xorg.libSM
-    alsaLib
-    cairo
     pharo-share
-    libuuid
-  ];
+    unzip
+  ] ++ libs;
 
   meta = with stdenv.lib; {
     description = "Clean and innovative Smalltalk-inspired environment";
@@ -167,7 +189,9 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://pharo.org;
     license = licenses.mit;
-    maintainers = [ maintainers.lukego ];
+    maintainers = [ maintainers.lukego maintainers.rydnr ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
+
+ nativeBuildInputs = [ autoreconfHook bash unzip glibc openssl gcc5 ] ++ libs;
 }
diff --git a/pkgs/development/pharo/vm/default.nix b/pkgs/development/pharo/vm/default.nix
index 5178551df453..3315d090a51c 100644
--- a/pkgs/development/pharo/vm/default.nix
+++ b/pkgs/development/pharo/vm/default.nix
@@ -1,13 +1,10 @@
 { stdenv, callPackage, pkgsi686Linux, makeWrapper, ...}:
 
 let
-  i686    = pkgsi686Linux.callPackage ./vms.nix {};
-  native  = callPackage ./vms.nix {};
+  x86_64  = callPackage ./vms.nix { };
 in
 
 rec {
-  cog32 = i686.cog;
-  spur32 = i686.spur;
-  spur64 = if stdenv.is64bit then native.spur else "none";
-  multi-vm-wrapper  = callPackage ../wrapper { inherit cog32 spur32 spur64; };
+  spur64 = if stdenv.is64bit then x86_64.spur else "none";
+  multi-vm-wrapper  = callPackage ../wrapper { inherit spur64; };
 }
diff --git a/pkgs/development/pharo/vm/vms.nix b/pkgs/development/pharo/vm/vms.nix
index 0e65a9b990ed..38ef7c24d63b 100644
--- a/pkgs/development/pharo/vm/vms.nix
+++ b/pkgs/development/pharo/vm/vms.nix
@@ -1,42 +1,59 @@
-{ cmake
-, stdenv
-, fetchurl
+{ alsaLib
+, autoreconfHook
 , bash
-, unzip
+, cairo
+, cmake
+, fetchFromGitHub
+, fetchurl
+, file
+, fontconfig
+, freetype
+, gcc5
+, gdk_pixbuf
+, gdb
+, glib
 , glibc
-, openssl
-, gcc
-, libgit2
+, gtk3-x11
+, lib
 , libGLU_combined
-, freetype
-, xorg
-, alsaLib
-, cairo
+, libgit2
+, libmoz2d
+, libpng
+, libpulseaudio
+, libssh2
+, libstdcxx5
 , libuuid
-, autoreconfHook
-, gcc48
-, fetchFromGitHub
+, libxcb
+, libXext
+, libXv
 , makeWrapper
+, openssl
+, pangox_compat
+, pixman
+, runCommand
 , runtimeShell
+, SDL2
+, squeak
+, stdenv
+, unzip
+, xlibs
+, xorg
 } @args:
 
 let
   pharo-vm-build = import ./build-vm.nix args;
-  pharo-vm-build-legacy = import ./build-vm-legacy.nix args;
 in
 
-let suffix = if stdenv.is64bit then "64" else "32"; in
-
 rec {
   # Build the latest VM
   spur = pharo-vm-build rec {
-    name = "pharo-spur${suffix}";
+    name = "pharo-spur64";
     version = "git.${revision}";
     src = fetchFromGitHub {
-      owner = "pharo-project";
-      repo = "pharo-vm";
+      owner = "studio";
+      repo = "opensmalltalk-vm";
       rev = revision;
-      sha256 = "0dkiy5fq1xn2n93cwf767xz24c01ic0wfw94jk9nvn7pmcfj7m62";
+      sha256 = "0v97qmwvr6k5iqx2yax4i5f7g2z9q6b3f2ym483pykhc167969cl";
     };
     # This metadata will be compiled into the VM and introspectable
     # from Smalltalk. This has been manually extracted from 'git log'.
@@ -44,22 +61,8 @@ rec {
     # The build would usually generate this automatically using
     # opensmalltalk-vm/.git_filters/RevDateURL.smudge but that script
     # is too impure to run from nix.
-    revision = "6a63f68a3dd4deb7c17dd2c7ac6e4dd4b0b6d937";
-    source-date = "Tue May 30 19:41:27 2017 -0700";
-    source-url  = "https://github.com/pharo-project/pharo-vm";
-  };
-
-  # Build an old ("legacy") CogV3 VM for running pre-spur images.
-  # (Could be nicer to build the latest VM in CogV3 mode but this is
-  # not supported on the Pharo VM variant at the moment.)
-  cog = pharo-vm-build-legacy rec {
-    version = "2016.02.18";
-    name = "pharo-cog${suffix}";
-    base-url = http://files.pharo.org/vm/src/vm-unix-sources/blessed;
-    src = fetchurl {
-      url = "${base-url}/pharo-vm-${version}.tar.bz2";
-      sha256 = "16n2zg7v2s1ml0vvpbhkw6khmgn637sr0d7n2b28qm5yc8pfhcj4";
-    };
+    revision = "2634b9afd1ed1272e98dffea9f81064942b2db66";
+    source-date = "Tue Feb 22 19:41:27 2019 -0700.1";
+    source-url  = "https://github.com/opensmalltalk/opensmalltalk-vm";
   };
-
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc3bbd55e23a..c7688846cc54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4013,6 +4013,8 @@ in
 
   libmongo-client = callPackage ../development/libraries/libmongo-client { };
 
+  libmoz2d = callPackage ../development/libraries/libmoz2d { };
+
   libmesode = callPackage ../development/libraries/libmesode { };
 
   libnabo = callPackage ../development/libraries/libnabo { };
