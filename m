From: "Erik Schnetter" <schnetter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New expression for Cactus build dependencies
Date: Fri, 04 Aug 2017 18:16:42 +0000
Message-ID: <27943.patch.383cf4afa83e@nixpkgs.nixlore.dev>
In-Reply-To: <27943@nixpkgs.nixlore.dev>
References: <27943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27943/commits/383cf4afa83e0ec641277b71c8464cfdf7c7b317
X-GitHub-Login: eschnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/cactusdeps/default.nix       | 36 +++++++++++++++++++
 .../libraries/libarchive/default.nix          |  3 +-
 .../development/libraries/libtiff/default.nix | 18 +++++-----
 pkgs/top-level/all-packages.nix               | 17 +++++++++
 4 files changed, 64 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/science/math/cactusdeps/default.nix

diff --git a/pkgs/applications/science/math/cactusdeps/default.nix b/pkgs/applications/science/math/cactusdeps/default.nix
new file mode 100644
index 000000000000..958579a2ac71
--- /dev/null
+++ b/pkgs/applications/science/math/cactusdeps/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, fetchurl
+, gcc
+, gfortran
+, fftw
+, hdf5
+, hdf5-cpp
+, hdf5-fortran
+, hdf5-mpi
+, hwloc
+, openblas
+, openmpi
+, openssl
+, zlib
+}:
+
+stdenv.mkDerivation {
+  name = "cactusdeps-0.1.0";
+  # builder = ./builder.sh;
+  src = fetchurl {
+    url = "mirror://gnu/hello/hello-2.10.tar.gz";
+    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
+  };
+  inherit gcc;
+  inherit gfortran;
+  inherit fftw;
+  inherit hdf5;
+  inherit hdf5-cpp;
+  inherit hdf5-fortran;
+  inherit hdf5-mpi;
+  inherit hwloc;
+  inherit openblas;
+  inherit openmpi;
+  inherit openssl;
+  inherit zlib;
+}
diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 89e2762e3ccb..eaa1e5f2d5d7 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -20,7 +20,8 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchurl {
       url = "https://github.com/libarchive/libarchive/commit/98dcbbf0bf4854bf987557e55e55fff7abbf3ea9.patch";
-      sha256 = "1934krf5imc9rq1av6immpsfn77pglanhz1csq8j22h9ab87n5z6";
+      # sha256 = "1934krf5imc9rq1av6immpsfn77pglanhz1csq8j22h9ab87n5z6";
+      sha256 = "0p1w1ikafkhb0lzsplpsks0zm0plxkn1mgnvwm5jvaqinw4l8db3";
     })
   ];
 
diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 595ec9d01ccf..008aac89dcc8 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -11,15 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "0419mh6kkhz5fkyl77gv0in8x4d2jpdpfs147y8mj86rrjlabmsr";
   };
 
-  prePatch =let
-      debian = fetchurl {
-        url = http://http.debian.net/debian/pool/main/t/tiff/tiff_4.0.8-2.debian.tar.xz;
-        sha256 = "1ssjh6vn9rvl2jwm34i3p89g8lj0c7fj3cziva9rj4vasfps58ng";
-      };
-    in ''
-      tar xf '${debian}'
-      patches="$patches $(cat debian/patches/series | sed 's|^|debian/patches/|')"
-    '';
+  # prePatch =let
+  #     debian = fetchurl {
+  #       url = http://http.debian.net/debian/pool/main/t/tiff/tiff_4.0.8-2.debian.tar.xz;
+  #       sha256 = "1ssjh6vn9rvl2jwm34i3p89g8lj0c7fj3cziva9rj4vasfps58ng";
+  #     };
+  #   in ''
+  #     tar xf '${debian}'
+  #     patches="$patches $(cat debian/patches/series | sed 's|^|debian/patches/|')"
+  #   '';
 
   outputs = [ "bin" "dev" "out" "doc" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f58d4234a515..d238519524ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16961,6 +16961,23 @@ with pkgs;
 
   blas = callPackage ../development/libraries/science/math/blas { };
 
+  cactusdeps = callPackage ../applications/science/math/cactusdeps {
+    gcc = pkgs.gcc;
+    gfortran = pkgs.gfortran;
+    # gcc = pkgs.gcc6;
+    # gfortran = pkgs.gfortran6;
+    fftw = pkgs.fftw;
+    hdf5 = pkgs.hdf5;
+    hdf5-cpp = pkgs.hdf5-cpp;
+    hdf5-fortran = pkgs.hdf5-fortran;
+    hdf5-mpi = pkgs.hdf5-mpi;
+    hwloc = pkgs.hwloc;
+    openblas = pkgs.openblas;
+    openmpi = pkgs.openmpi;
+    openssl = pkgs.openssl;
+    zlib = pkgs.zlib;
+  };
+
   clblas-cuda = callPackage ../development/libraries/science/math/clblas/cuda {
     cudatoolkit = pkgs.cudatoolkit75;
     inherit (linuxPackages) nvidia_x11;
