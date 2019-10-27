From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] treewide: fix CFLAGS for structured attrs
Date: Sun, 27 Oct 2019 10:49:29 +0000
Message-ID: <72074.patch.6860f87ae6e9@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/6860f87ae6e92bbf0cb3d062c50a3644d15328e2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freetype/default.nix      | 4 ++--
 pkgs/development/libraries/gdal/default.nix          | 5 ++---
 pkgs/development/libraries/libspatialite/default.nix | 2 +-
 pkgs/development/libraries/ncurses/default.nix       | 2 +-
 pkgs/development/ocaml-modules/zarith/default.nix    | 2 +-
 pkgs/stdenv/generic/make-derivation.nix              | 1 +
 pkgs/tools/misc/rmlint/default.nix                   | 2 +-
 7 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 6eaf1bbcc2f4..3693b13e4f6c 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -53,10 +53,10 @@ in stdenv.mkDerivation rec {
   configureFlags = [ "--bindir=$(dev)/bin" "--enable-freetype-config" ];
 
   # native compiler to generate building tool
-  CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
+  env.CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
 
   # The asm for armel is written with the 'asm' keyword.
-  CFLAGS = optionalString stdenv.isAarch32 "-std=gnu99";
+  env.CFLAGS = optionalString stdenv.isAarch32 "-std=gnu99";
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 7f3e796bbf1b..ac9033a687a3 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -58,12 +58,11 @@ stdenv.mkDerivation rec {
     "--with-geos=${geos}/bin/geos-config" # optional
     "--with-hdf4=${hdf4.dev}" # optional
     "--with-xml2=${libxml2.dev}/bin/xml2-config" # optional
-    (if netcdfSupport then "--with-netcdf=${netcdf}" else "")
-  ];
+  ] ++ stdenv.lib.optional netcdfSupport "--with-netcdf=${netcdf}";
 
   hardeningDisable = [ "format" ];
 
-  CXXFLAGS = "-fpermissive";
+  env.CXXFLAGS = "-fpermissive";
 
   # - Unset CC and CXX as they confuse libtool.
   # - teach gdal that libdf is the legacy name for libhdf
diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
index 7bd22248d876..8ee4589f438e 100644
--- a/pkgs/development/libraries/libspatialite/default.nix
+++ b/pkgs/development/libraries/libspatialite/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  CFLAGS = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H=1";
+  env.CFLAGS = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H=1";
 
   postInstall = "" + optionalString stdenv.isDarwin ''
     ln -s $out/lib/mod_spatialite.{so,dylib}
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 8b91246b6fdc..ff576fd0afb7 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     ];
 
   # Only the C compiler, and explicitly not C++ compiler needs this flag on solaris:
-  CFLAGS = lib.optionalString stdenv.isSunOS "-D_XOPEN_SOURCE_EXTENDED";
+  env.CFLAGS = lib.optionalString stdenv.isSunOS "-D_XOPEN_SOURCE_EXTENDED";
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/zarith/default.nix b/pkgs/development/ocaml-modules/zarith/default.nix
index f0cb5a594858..b526281340ef 100644
--- a/pkgs/development/ocaml-modules/zarith/default.nix
+++ b/pkgs/development/ocaml-modules/zarith/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   patchPhase = "patchShebangs ./z_pp.pl";
   dontAddPrefix = true;
-  configureFlags = [ "-installdir ${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib" ];
+  configureFlags = [ "-installdir" "${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib" ];
 
   preInstall = "mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs";
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2194f812cf61..4e2d26d9e8fc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -101,6 +101,7 @@ in rec {
     assert lib.isList (attrs.patchFlags or []);
     assert lib.isList (attrs.installFlags or []);
     assert lib.isList (attrs.installTargets or []);
+    assert !(attrs ? CFLAGS);
     assert !(attrs ? CXXFLAGS);
     assert !(attrs ? NIX_LDFLAGS);
     assert !(attrs ? NIX_CFLAGS_COMPILE);
diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index b4d50a7f9ca5..74bfc6c27498 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "1b5cziam14h80xrfb285fmfrzz2rligxcpsq1xsig14xf4l2875i";
   };
 
-  CFLAGS="-I${stdenv.lib.getDev utillinux}/include";
+  env.CFLAGS = "-I${stdenv.lib.getDev utillinux}/include";
 
   nativeBuildInputs = [
     pkgconfig sphinx gettext scons
