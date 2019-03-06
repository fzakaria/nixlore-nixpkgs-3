From: "Jose San Leandro" <jose.sanleandro@osoco.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/83] Splitting vms.nix into i686 and x86_64
Date: Wed, 06 Mar 2019 07:43:34 +0000
Message-ID: <56935.patch.e972dcfc45b3@nixpkgs.nixlore.dev>
In-Reply-To: <56935@nixpkgs.nixlore.dev>
References: <56935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56935/commits/e972dcfc45b39edc71953a2b79bdba264ecf877b
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/build-vm-legacy.nix |  7 +-
 pkgs/development/pharo/vm/build-vm.nix        | 17 ++--
 pkgs/development/pharo/vm/default.nix         |  7 +-
 pkgs/development/pharo/vm/vms-i686.nix        | 83 +++++++++++++++++++
 pkgs/development/pharo/vm/vms-x86_64.nix      | 69 +++++++++++++++
 pkgs/development/pharo/vm/vms.nix             | 68 ---------------
 6 files changed, 166 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/development/pharo/vm/vms-i686.nix
 create mode 100644 pkgs/development/pharo/vm/vms-x86_64.nix
 delete mode 100644 pkgs/development/pharo/vm/vms.nix

diff --git a/pkgs/development/pharo/vm/build-vm-legacy.nix b/pkgs/development/pharo/vm/build-vm-legacy.nix
index 75ef870b8a1b..534c8fc5e2c0 100644
--- a/pkgs/development/pharo/vm/build-vm-legacy.nix
+++ b/pkgs/development/pharo/vm/build-vm-legacy.nix
@@ -47,9 +47,10 @@ stdenv.mkDerivation rec {
     ln -s "${pharo-share}/lib/"*.sources $prefix/lib/$name
   '';
 
-  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ cairo libGLU_combined freetype openssl libuuid alsaLib xorg.libICE xorg.libSM ];
-  nativeBuildInputs = [ unzip cmake gcc5 makeWrapper ];
-  buildInputs = [ bash glibc openssl libGLU_combined freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
+  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ cairo libGLU_combined freetype
+  openssl libuuid alsaLib xorg.libICE xorg.libSM ]; nativeBuildInputs = [ unzip
+  cmake gcc5 makeWrapper ]; buildInputs = [ bash glibc openssl libGLU_combined
+  freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
 
   meta = {
     description = "Clean and innovative Smalltalk-inspired environment";
diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 06551d169b57..172c20c4ad40 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
   # Configure with options modeled on the 'mvm' build script from the vm.
   configureScript = "platforms/unix/config/configure";
   configureFlags = [ "--without-npsqueak"
-#                     "--with-vmversion=5.0"
+                     "--with-vmversion=5.0"
                      "--with-src=${vm}" ];
   CFLAGS = "-DPharoVM -m${archbits} -DIMMUTABILITY=1 -msse2 -D_GNU_SOURCE -DCOGMTVM=0 -g -O2 -DNDEBUG";
   LDFLAGS = "-Wl,-z,now";
@@ -159,18 +159,13 @@ stdenv.mkDerivation rec {
     EOF
     chmod +x "$out/bin/${cmd}"
     ln -s ${libgit2}/lib/libgit2.so* "$out/"
-    patchelf --set-rpath $(patchelf --print-rpath "$out/pharo"):${libmoz2d}/lib $out/pharo
+    patchelf --set-rpath $(patchelf --print-rpath "$out/pharo"):${libmoz2d}/lib:${freetype}/lib $out/pharo
   '';
 
   enableParallelBuilding = true;
 
-#  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    bash
-    glibc
-    pharo-share
-    unzip
-  ] ++ libs;
+  nativeBuildInputs = [ autoreconfHook bash unzip glibc openssl gcc5 ] ++ libs;
+  buildInputs = [ bash glibc pharo-share unzip ] ++ libs;
 
   meta = with stdenv.lib; {
     description = "Clean and innovative Smalltalk-inspired environment";
@@ -189,9 +184,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://pharo.org;
     license = licenses.mit;
-    maintainers = [ maintainers.lukego maintainers.rydnr ];
+    maintainers = [ maintainers.lukego ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
-
- nativeBuildInputs = [ autoreconfHook bash unzip glibc openssl gcc5 ] ++ libs;
 }
diff --git a/pkgs/development/pharo/vm/default.nix b/pkgs/development/pharo/vm/default.nix
index 3315d090a51c..4e0458618b54 100644
--- a/pkgs/development/pharo/vm/default.nix
+++ b/pkgs/development/pharo/vm/default.nix
@@ -1,10 +1,13 @@
 { stdenv, callPackage, pkgsi686Linux, makeWrapper, ...}:
 
 let
-  x86_64  = callPackage ./vms.nix { };
+  i686    = pkgsi686Linux.callPackage ./vms-i686.nix {};
+  x86_64  = callPackage ./vms-x86_64.nix { };
 in
 
 rec {
+  cog32 = i686.cog;
+  spur32 = if stdenv.is64bit then i686.spur else x86_64.spur;
   spur64 = if stdenv.is64bit then x86_64.spur else "none";
-  multi-vm-wrapper  = callPackage ../wrapper { inherit spur64; };
+  multi-vm-wrapper  = callPackage ../wrapper { inherit spur64 spur32 cog32; };
 }
diff --git a/pkgs/development/pharo/vm/vms-i686.nix b/pkgs/development/pharo/vm/vms-i686.nix
new file mode 100644
index 000000000000..b2b33747e83c
--- /dev/null
+++ b/pkgs/development/pharo/vm/vms-i686.nix
@@ -0,0 +1,83 @@
+{ alsaLib
+, autoreconfHook
+, bash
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
+, glibc
+, gtk3-x11
+, lib
+, libGLU_combined
+, libgit2
+, libmoz2d
+, libpng
+, libpulseaudio
+, libssh2
+, libstdcxx5
+, libuuid
+, libxcb
+, libXext
+, libXv
+, makeWrapper
+, openssl
+, pangox_compat
+, pixman
+, runCommand
+, runtimeShell
+, SDL2
+, squeak
+, stdenv
+, unzip
+, xlibs
+, xorg
+} @args:
+
+let
+  pharo-vm-build-legacy = import ./build-vm-legacy.nix args;
+  pharo-vm-build = import ./build-vm.nix args;
+  suffix = if stdenv.is64bit then "64" else "32";
+in
+
+rec {
+  # Build the latest VM
+  spur = pharo-vm-build rec {
+    name = "pharo-spur${suffix}";
+    version = "git.${revision}";
+    src = fetchFromGitHub {
+      owner = "studio";
+      repo = "opensmalltalk-vm";
+      rev = revision;
+      sha256 = "0v97qmwvr6k5iqx2yax4i5f7g2z9q6b3f2ym483pykhc167969cl";
+    };
+    # This metadata will be compiled into the VM and introspectable
+    # from Smalltalk. This has been manually extracted from 'git log'.
+    #
+    # The build would usually generate this automatically using
+    # opensmalltalk-vm/.git_filters/RevDateURL.smudge but that script
+    # is too impure to run from nix.
+    revision = "2634b9afd1ed1272e98dffea9f81064942b2db66";
+    source-date = "Tue Feb 22 19:41:27 2019 -0700.1";
+    source-url  = "https://github.com/opensmalltalk/opensmalltalk-vm";
+  };
+
+  # Build an old ("legacy") CogV3 VM for running pre-spur images.
+  # (Could be nicer to build the latest VM in CogV3 mode but this is
+  # not supported on the Pharo VM variant at the moment.)
+  cog = pharo-vm-build-legacy rec {
+    version = "2016.02.18";
+    name = "pharo-cog32";
+    base-url = http://files.pharo.org/vm/src/vm-unix-sources/blessed;
+    src = fetchurl {
+      url = "${base-url}/pharo-vm-${version}.tar.bz2";
+      sha256 = "16n2zg7v2s1ml0vvpbhkw6khmgn637sr0d7n2b28qm5yc8pfhcj4";
+    };
+  };
+}
diff --git a/pkgs/development/pharo/vm/vms-x86_64.nix b/pkgs/development/pharo/vm/vms-x86_64.nix
new file mode 100644
index 000000000000..ae70f66e79a6
--- /dev/null
+++ b/pkgs/development/pharo/vm/vms-x86_64.nix
@@ -0,0 +1,69 @@
+{ alsaLib
+, autoreconfHook
+, bash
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
+, glibc
+, gtk3-x11
+, lib
+, libGLU_combined
+, libgit2
+, libmoz2d
+, libpng
+, libpulseaudio
+, libssh2
+, libstdcxx5
+, libuuid
+, libxcb
+, libXext
+, libXv
+, makeWrapper
+, openssl
+, pangox_compat
+, pixman
+, runCommand
+, runtimeShell
+, SDL2
+, squeak
+, stdenv
+, unzip
+, xlibs
+, xorg
+} @args:
+
+let
+  pharo-vm-build = import ./build-vm.nix args;
+  suffix = if stdenv.is64bit then "64" else "32";
+in
+
+rec {
+  # Build the latest VM
+  spur = pharo-vm-build rec {
+    name = "pharo-spur${suffix}";
+    version = "git.${revision}";
+    src = fetchFromGitHub {
+      owner = "studio";
+      repo = "opensmalltalk-vm";
+      rev = revision;
+      sha256 = "0v97qmwvr6k5iqx2yax4i5f7g2z9q6b3f2ym483pykhc167969cl";
+    };
+    # This metadata will be compiled into the VM and introspectable
+    # from Smalltalk. This has been manually extracted from 'git log'.
+    #
+    # The build would usually generate this automatically using
+    # opensmalltalk-vm/.git_filters/RevDateURL.smudge but that script
+    # is too impure to run from nix.
+    revision = "2634b9afd1ed1272e98dffea9f81064942b2db66";
+    source-date = "Tue Feb 22 19:41:27 2019 -0700.1";
+    source-url  = "https://github.com/opensmalltalk/opensmalltalk-vm";
+  };
+}
diff --git a/pkgs/development/pharo/vm/vms.nix b/pkgs/development/pharo/vm/vms.nix
deleted file mode 100644
index 38ef7c24d63b..000000000000
--- a/pkgs/development/pharo/vm/vms.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ alsaLib
-, autoreconfHook
-, bash
-, cairo
-, cmake
-, fetchFromGitHub
-, fetchurl
-, file
-, fontconfig
-, freetype
-, gcc5
-, gdk_pixbuf
-, gdb
-, glib
-, glibc
-, gtk3-x11
-, lib
-, libGLU_combined
-, libgit2
-, libmoz2d
-, libpng
-, libpulseaudio
-, libssh2
-, libstdcxx5
-, libuuid
-, libxcb
-, libXext
-, libXv
-, makeWrapper
-, openssl
-, pangox_compat
-, pixman
-, runCommand
-, runtimeShell
-, SDL2
-, squeak
-, stdenv
-, unzip
-, xlibs
-, xorg
-} @args:
-
-let
-  pharo-vm-build = import ./build-vm.nix args;
-in
-
-rec {
-  # Build the latest VM
-  spur = pharo-vm-build rec {
-    name = "pharo-spur64";
-    version = "git.${revision}";
-    src = fetchFromGitHub {
-      owner = "studio";
-      repo = "opensmalltalk-vm";
-      rev = revision;
-      sha256 = "0v97qmwvr6k5iqx2yax4i5f7g2z9q6b3f2ym483pykhc167969cl";
-    };
-    # This metadata will be compiled into the VM and introspectable
-    # from Smalltalk. This has been manually extracted from 'git log'.
-    #
-    # The build would usually generate this automatically using
-    # opensmalltalk-vm/.git_filters/RevDateURL.smudge but that script
-    # is too impure to run from nix.
-    revision = "2634b9afd1ed1272e98dffea9f81064942b2db66";
-    source-date = "Tue Feb 22 19:41:27 2019 -0700.1";
-    source-url  = "https://github.com/opensmalltalk/opensmalltalk-vm";
-  };
-}
