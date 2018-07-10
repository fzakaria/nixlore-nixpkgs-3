From: "Markus Ankenbrand" <markus@ankenbrand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rhdf5: fix installation
Date: Tue, 10 Jul 2018 14:42:13 +0000
Message-ID: <43287.patch.89f44c1314e4@nixpkgs.nixlore.dev>
In-Reply-To: <43287@nixpkgs.nixlore.dev>
References: <43287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43287/commits/89f44c1314e4bf541036b3377b4285a9ddf5bfa3
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #43285
---
 pkgs/development/r-modules/default.nix            |  5 +++--
 pkgs/development/r-modules/patches/Rhdf5lib.patch | 12 ++++++++++++
 pkgs/development/r-modules/patches/rhdf5.patch    | 12 ------------
 3 files changed, 15 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/r-modules/patches/Rhdf5lib.patch
 delete mode 100644 pkgs/development/r-modules/patches/rhdf5.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7827cf8b290..d5b0aa010ca1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -313,6 +313,7 @@ let
     Rglpk = [ pkgs.glpk ];
     RGtk2 = [ pkgs.gtk2.dev ];
     rhdf5 = [ pkgs.zlib ];
+    Rhdf5lib = [ pkgs.zlib ];
     Rhpc = [ pkgs.zlib pkgs.bzip2.dev pkgs.icu pkgs.lzma.dev pkgs.openmpi pkgs.pcre.dev ];
     Rhtslib = [ pkgs.zlib.dev pkgs.automake pkgs.autoconf ];
     RJaCGH = [ pkgs.zlib.dev ];
@@ -744,8 +745,8 @@ let
       patches = [ ./patches/BayesXsrc.patch ];
     });
 
-    rhdf5 = old.rhdf5.overrideDerivation (attrs: {
-      patches = [ ./patches/rhdf5.patch ];
+    Rhdf5lib = old.Rhdf5lib.overrideDerivation (attrs: {
+      patches = [ ./patches/Rhdf5lib.patch ];
     });
 
     rJava = old.rJava.overrideDerivation (attrs: {
diff --git a/pkgs/development/r-modules/patches/Rhdf5lib.patch b/pkgs/development/r-modules/patches/Rhdf5lib.patch
new file mode 100644
index 000000000000..dcd9b61798bd
--- /dev/null
+++ b/pkgs/development/r-modules/patches/Rhdf5lib.patch
@@ -0,0 +1,12 @@
+diff --git a/configure b/configure
+index e2d292e..b13c0db 100755
+--- a/configure
++++ b/configure
+@@ -2880,6 +2880,7 @@ $MAKE
+ echo "building the hdf5 library...";
+ cd ../;
+ ## we add the '-w' flag to suppress all the warnings hdf5 prints
++sed -i 's#/bin/mv#mv#' configure
+ ./configure --with-pic --enable-shared=no --enable-cxx \
+     --with-szlib \
+     CXX="${CXX}" CXFLAGS="${CXXFLAGS} -w" \
diff --git a/pkgs/development/r-modules/patches/rhdf5.patch b/pkgs/development/r-modules/patches/rhdf5.patch
deleted file mode 100644
index 86ada84c722f..000000000000
--- a/pkgs/development/r-modules/patches/rhdf5.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/configure b/configure
-index e3e21e8..3d947b6 100755
---- a/configure
-+++ b/configure
-@@ -2859,6 +2859,7 @@ fi;
- 
- echo "building the bundled hdf5 library...";
- cd ${BASEPBNAME};
-+sed -i 's#/bin/mv#mv#' configure
- ./configure  --with-pic --enable-shared=no CXX="${CXX}" CXXFLAGS="${CXXFLAGS}" CC="${CC}" CFLAGS="${CFLAGS}" F77="${F77}"
- $MAKE lib
- cd ../../
