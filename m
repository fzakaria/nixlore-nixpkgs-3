From: "Thomas Mader" <thomas.mader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dmd: 2.067.1 -> 2.069.1 (dmd 2.067.1 is used to bootstrap the new dmd frontend written in D.
Date: Sat, 28 Nov 2015 17:45:15 +0000
Message-ID: <11327.patch.c028e3775045@nixpkgs.nixlore.dev>
In-Reply-To: <11327@nixpkgs.nixlore.dev>
References: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327/commits/c028e377504579f53bd13b2615ea4473d6ca46e7
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 pkgs/development/compilers/dmd/default.nix    | 20 ++++--
 .../development/compilers/dmd/dmd.2.067.1.nix | 67 +++++++++++++++++++
 3 files changed, 81 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/compilers/dmd/dmd.2.067.1.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 899ef2940629..5c9d23fe0ad0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -256,6 +256,7 @@
   thammers = "Tobias Hammerschmidt <jawr@gmx.de>";
   the-kenny = "Moritz Ulrich <moritz@tarn-vedra.de>";
   theuni = "Christian Theune <ct@flyingcircus.io>";
+  thomad = "Thomas Mader <thomas.mader@gmail.com>";
   thoughtpolice = "Austin Seipp <aseipp@pobox.com>";
   titanous = "Jonathan Rudenberg <jonathan@titanous.com>";
   tomberek = "Thomas Bereknyei <tomberek@gmail.com>";
diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 90359ce04dd3..7704e76b72a0 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,14 +1,19 @@
-{ stdenv, fetchurl, unzip, curl, makeWrapper, gcc }:
+{ stdenv, callPackage, fetchurl, unzip, which, makeWrapper, gcc }:
 
-stdenv.mkDerivation {
-  name = "dmd-2.067.1";
+let
+  bootstrap = callPackage ./dmd.2.067.1.nix { };
+in
+
+stdenv.mkDerivation rec {
+  version = "2.069.1";
+  name = "dmd-${version}";
 
   src = fetchurl {
-    url = http://downloads.dlang.org/releases/2015/dmd.2.067.1.zip;
-    sha256 = "0ny99vfllvvgcl79pwisxcdnb3732i827k9zg8c0j4s0n79k5z94";
+    url = "http://downloads.dlang.org/releases/2015/dmd.${version}.zip";
+    sha256 = "1g1sff6zp8cnzrlffwjfh0ff2y2ijhd558nz5fhbwwffrjgz4wwc";
   };
 
-  buildInputs = [ unzip curl makeWrapper ];
+  buildInputs = [ unzip which makeWrapper ];
 
   # Allow to use "clang++", commented in Makefile
   postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
@@ -17,7 +22,7 @@ stdenv.mkDerivation {
 
   buildPhase = ''
       cd src/dmd
-      make -f posix.mak INSTALL_DIR=$out
+      make -f posix.mak INSTALL_DIR=$out HOST_DC=${bootstrap}/bin/dmd
       export DMD=$PWD/dmd
       cd ../druntime
       make -f posix.mak INSTALL_DIR=$out DMD=$DMD
@@ -60,6 +65,7 @@ stdenv.mkDerivation {
     description = "D language compiler";
     homepage = http://dlang.org/;
     license = licenses.free; # parts under different licenses
+    maintainers = [ stdenv.lib.maintainers.thomad ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/compilers/dmd/dmd.2.067.1.nix b/pkgs/development/compilers/dmd/dmd.2.067.1.nix
new file mode 100644
index 000000000000..c9b386ec3fe7
--- /dev/null
+++ b/pkgs/development/compilers/dmd/dmd.2.067.1.nix
@@ -0,0 +1,67 @@
+{ stdenv, fetchurl, unzip, makeWrapper, gcc }:
+
+stdenv.mkDerivation rec {
+  version = "2.067.1";
+  name = "dmd-${version}";
+
+  src = fetchurl {
+    url = "http://downloads.dlang.org/releases/2015/dmd.${version}.zip";
+    sha256 = "0ny99vfllvvgcl79pwisxcdnb3732i827k9zg8c0j4s0n79k5z94";
+  };
+
+  buildInputs = [ unzip makeWrapper ];
+
+  # Allow to use "clang++", commented in Makefile
+  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
+      substituteInPlace src/dmd/posix.mak --replace g++ clang++
+  '';
+
+  buildPhase = ''
+      cd src/dmd
+      make -f posix.mak INSTALL_DIR=$out
+      export DMD=$PWD/dmd
+      cd ../druntime
+      make -f posix.mak INSTALL_DIR=$out DMD=$DMD
+      cd ../phobos
+      make -f posix.mak INSTALL_DIR=$out DMD=$DMD
+      cd ../..
+  '';
+
+  installPhase = ''
+      cd src/dmd
+      mkdir $out
+      mkdir $out/bin
+      cp dmd $out/bin
+
+      cd ../druntime
+      mkdir $out/include
+      mkdir $out/include/d2
+      cp -r import/* $out/include/d2
+
+      cd ../phobos
+      mkdir $out/lib
+      ${let bits = if stdenv.is64bit then "64" else "32";
+            osname = if stdenv.isDarwin then "osx" else "linux"; in
+      "cp generated/${osname}/release/${bits}/libphobos2.a $out/lib"
+      }
+
+      cp -r std $out/include/d2
+      cp -r etc $out/include/d2
+
+      wrapProgram $out/bin/dmd --prefix PATH ":" "${gcc}/bin/"
+
+      cd $out/bin
+      tee dmd.conf << EOF
+      [Environment]
+      DFLAGS=-I$out/include/d2 -L-L$out/lib -L--no-warn-search-mismatch -L--export-dynamic
+      EOF
+  '';
+
+  meta = with stdenv.lib; {
+    description = "D language compiler";
+    homepage = http://dlang.org/;
+    license = licenses.free; # parts under different licenses
+    maintainers = [ stdenv.lib.maintainers.thomad ];
+    platforms = platforms.unix;
+  };
+}
