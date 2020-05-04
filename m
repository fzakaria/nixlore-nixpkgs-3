From: "Ben Justus Bals" <benbals@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] squeak: 4.10.2.2614 -> 202003021730
Date: Mon, 04 May 2020 08:36:22 +0000
Message-ID: <86741.patch.af2e47605b32@nixpkgs.nixlore.dev>
In-Reply-To: <86741@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741/commits/af2e47605b326ae117c80939f42b73620b4100a7
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 59 +++++++++++++------
 1 file changed, 40 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index c8379fe90909..9687d84d64ed 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -1,33 +1,54 @@
-{ stdenv, fetchurl, cmake, coreutils, dbus, freetype, glib, gnused
-, libpthreadstubs, pango, pkgconfig, libpulseaudio, which }:
+{ stdenv, fetchFromGitHub, lib, alsaLib, autoconf, automake, bash, clang, coreutils
+, freetype, git, glib, libpulseaudio, libtool, libuuid, makeWrapper, openssl
+, pango, perl, xorg }:
 
 stdenv.mkDerivation rec {
   pname = "squeak";
-  version = "4.10.2.2614";
+  version = "202003021730";
 
-  src = fetchurl {
+  src = fetchFromGitHub {
+    owner="OpenSmalltalk";
+    repo="opensmalltalk-vm";
+    rev="${version}";
     sha256 = "0bpwbnpy2sb4gylchfx50sha70z36bwgdxraym4vrr93l8pd3dix";
-    url = "http://squeakvm.org/unix/release/Squeak-${version}-src.tar.gz";
   };
 
-  buildInputs = [ coreutils dbus freetype glib gnused libpthreadstubs
-    pango libpulseaudio which ];
-  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [
+    alsaLib
+    autoconf
+    automake
+    bash
+    clang
+    coreutils
+    freetype
+    git
+    glib
+    libpulseaudio
+    libtool
+    makeWrapper
+    openssl
+    pango
+    perl
+  ];
 
-  postPatch = ''
-    for i in squeak.in squeak.sh.in; do
-      substituteInPlace unix/cmake/$i --replace "PATH=" \
-        "PATH=${stdenv.lib.makeBinPath [ coreutils gnused which ]} #"
-    done
-  '';
+  ldLibraryPath = stdenv.lib.makeLibraryPath  [
+    libuuid
+    xorg.libX11
+  ];
 
-  configurePhase = ''
-    unix/cmake/configure --prefix=$out --enable-mpg-{mmx,pthreads}
+  buildPhase = ''
+   find . -type f -exec sed -i -e 's/\/usr\/bin\/env/${lib.escape ["/"] coreutils.outPath}\/bin\/env/g' {} \;
+   ./scripts/updateSCCSVersions
+   cd build.linux64x64/squeak.cog.spur/build.debug
+   printf "\n" | ./mvm
+   make
   '';
 
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a . $out/bin
+    wrapProgram "$out/bin/squeak" --prefix LD_LIBRARY_PATH ${ldLibraryPath}
+  '';
 
   meta = with stdenv.lib; {
     description = "Smalltalk programming language and environment";
