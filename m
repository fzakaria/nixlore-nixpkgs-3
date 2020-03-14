From: "Tim Sears" <tim@timsears.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rhdf5: fix installation for v1.4.3
Date: Sat, 14 Mar 2020 19:43:56 +0000
Message-ID: <82608.patch.62ec0d8376e0@nixpkgs.nixlore.dev>
In-Reply-To: <82608@nixpkgs.nixlore.dev>
References: <82608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82608/commits/62ec0d8376e032ff08b0fdd810d8fc19dab283a7
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix            |  2 +-
 pkgs/development/r-modules/patches/Rhdf5lib.patch | 11 ++++++-----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d340f3c46365..00df821597d7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -312,7 +312,7 @@ let
     Rglpk = [ pkgs.glpk ];
     RGtk2 = [ pkgs.gtk2.dev ];
     rhdf5 = [ pkgs.zlib ];
-    Rhdf5lib = [ pkgs.zlib ];
+    Rhdf5lib = [ pkgs.zlib.dev ];
     Rhpc = [ pkgs.zlib pkgs.bzip2.dev pkgs.icu pkgs.lzma.dev pkgs.openmpi pkgs.pcre.dev ];
     Rhtslib = [ pkgs.zlib.dev pkgs.automake pkgs.autoconf ];
     rjags = [ pkgs.jags ];
diff --git a/pkgs/development/r-modules/patches/Rhdf5lib.patch b/pkgs/development/r-modules/patches/Rhdf5lib.patch
index dcd9b61798bd..4b3bae740f99 100644
--- a/pkgs/development/r-modules/patches/Rhdf5lib.patch
+++ b/pkgs/development/r-modules/patches/Rhdf5lib.patch
@@ -1,12 +1,13 @@
 diff --git a/configure b/configure
-index e2d292e..b13c0db 100755
+index 8eed99e..e4d0f02 100755
 --- a/configure
 +++ b/configure
-@@ -2880,6 +2880,7 @@ $MAKE
+@@ -3964,6 +3964,8 @@ echo ${ZLIB_HOME}
+ 
  echo "building the hdf5 library...";
  cd ../;
- ## we add the '-w' flag to suppress all the warnings hdf5 prints
 +sed -i 's#/bin/mv#mv#' configure
++ 
  ./configure --with-pic --enable-shared=no --enable-cxx \
-     --with-szlib \
-     CXX="${CXX}" CXFLAGS="${CXXFLAGS} -w" \
+     --with-szlib=${SZIP_DIR}/szip --with-zlib=${ZLIB_HOME} \
+     CXX="${CXX}" CXXFLAGS="${CXXFLAGS} ${CXXPICFLAGS}" \
