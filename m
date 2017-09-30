From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] giac: refactor
Date: Sat, 30 Sep 2017 10:33:13 +0000
Message-ID: <29947.patch.0c14753a4a12@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947/commits/0c14753a4a122109690a6d968c63813e55b5e5a5
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/giac/default.nix             | 44 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  8 ++--
 2 files changed, 28 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
index 5f1af4fe9c60..4ef00d56f182 100644
--- a/pkgs/applications/science/math/giac/default.nix
+++ b/pkgs/applications/science/math/giac/default.nix
@@ -1,47 +1,51 @@
-{stdenv, fetchurl, gmp, mpfr, pari, ntl, gsl, blas,
-readline, gettext, liblapackWithAtlas, bison, yacc, flex,
-mpfi,  libpng, libao, gfortran, texlive, hevea, perl,
-enableGui ? true, mesa ? null, xorg ? null, fltk ? null,
+{ stdenv, fetchurl, texlive, bison, flex
+, gmp, mpfr, pari, ntl, gsl, blas, mpfi, liblapackWithAtlas
+, readline, gettext, libpng, libao, gfortran, perl
+, enableGUI ? false, mesa ? null, xorg ? null, fltk ? null
 }:
 
-assert enableGui -> mesa != null && xorg != null && fltk != null;
+assert enableGUI -> mesa != null && xorg != null && fltk != null;
 
 stdenv.mkDerivation rec {
-  name = "giac-${version}";
+  name = "${attr}-${version}";
+  attr = if enableGUI then "giac-with-xcas" else "giac";
   version = "1.4.9";
 
   src = fetchurl {
-    url = "https://www-fourier.ujf-grenoble.fr/~parisse/giac/${name}.tar.bz2";
+    url = "https://www-fourier.ujf-grenoble.fr/~parisse/giac/giac-${version}.tar.bz2";
     sha256 = "1n7xxgpqrsq7cv5wgcmgag6jvxw5wijkf1yv1r5aizlf1rc7dhai";
   };
 
-
-  patchPhase = ''
-    for i in doc/*/Makefile* ; do
+  postPatch = ''
+    for i in doc/*/Makefile*; do
       substituteInPlace "$i" --replace "/bin/cp" "cp";
     done;
-    '';
+  '';
 
   nativeBuildInputs = [
-    texlive.combined.scheme-small hevea
+    texlive.combined.scheme-small bison flex
   ];
 
+  # perl is only needed for patchShebangs fixup.
   buildInputs = [
-    gmp mpfr pari ntl gsl mpfi liblapackWithAtlas bison yacc flex readline
-    gettext blas libpng gfortran perl
-  ] ++ stdenv.lib.optionals enableGui [
+    gmp mpfr pari ntl gsl blas mpfi liblapackWithAtlas
+    readline gettext libpng libao gfortran perl
+  ] ++ stdenv.lib.optionals enableGUI [
     mesa fltk xorg.libX11
   ];
 
+  outputs = [ "out" ];
+
   enableParallelBuilding = true;
   hardeningDisable = [ "format" "bindnow" "relro" ];
 
   configureFlags = [
-      "--enable-gc" "--enable-png" "--enable-gsl" "--enable-lapack"
-      "--enable-pari" "--enable-ntl" "--enable-gmpxx" # "--enable-cocoa"
-      "--enable-ao" ] ++ stdenv.lib.optionals enableGui [
-      "--enable-gui" "--with-x"
-    ];
+    "--enable-gc" "--enable-png" "--enable-gsl" "--enable-lapack"
+    "--enable-pari" "--enable-ntl" "--enable-gmpxx" # "--enable-cocoa"
+    "--enable-ao"
+  ] ++ stdenv.lib.optionals enableGUI [
+    "--enable-gui" "--with-x"
+  ];
 
   postInstall = ''
     # example Makefiles contain the full path to some commands
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24d8aa5ddaf2..28a6eafe1306 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9279,8 +9279,8 @@ with pkgs;
 
   libminc = callPackage ../development/libraries/libminc { };
 
-  libmirage = callPackage ../misc/emulators/cdemu/libmirage.nix { }; 
-  
+  libmirage = callPackage ../misc/emulators/cdemu/libmirage.nix { };
+
   libmkv = callPackage ../development/libraries/libmkv { };
 
   libmms = callPackage ../development/libraries/libmms { };
@@ -18435,8 +18435,8 @@ with pkgs;
 
   gfan = callPackage ../applications/science/math/gfan {};
 
-  xcas = callPackage ../applications/science/math/giac { };
-  giac = xcas.override { enableGui = false;};
+  giac = callPackage ../applications/science/math/giac { };
+  giac-with-xcas = giac.override { enableGUI = true; };
 
   ginac = callPackage ../applications/science/math/ginac { };
 
