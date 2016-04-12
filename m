From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hdf5: 1.10.0 -> 1.10.0-patch1
Date: Tue, 12 Apr 2016 11:32:23 +0000
Message-ID: <14622.patch.db3e20b8a33b@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622/commits/db3e20b8a33b311c799d3d0d6344032b1fd9c369
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix         |  6 ++----
 pkgs/tools/misc/hdf5/hl-H5LDpublic.patch | 10 ----------
 2 files changed, 2 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/tools/misc/hdf5/hl-H5LDpublic.patch

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 687b413950b5..d4f72d7a36fb 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -17,15 +17,13 @@ assert !cpp || mpi == null;
 with { inherit (stdenv.lib) optional optionals; };
 
 stdenv.mkDerivation rec {
-  version = "1.10.0";
+  version = "1.10.0-patch1";
   name = "hdf5-${version}";
   src = fetchurl {
     url = "http://www.hdfgroup.org/ftp/HDF5/releases/hdf5-1.10/${name}/src/${name}.tar.bz2";
-    sha256 = "0a1xfj73ipykiq01n9y1d6f0k2wa972fx8xxndm0c5vkgkf71zri";
+    sha256 = "1fnzdw0ay5mm9v2vjxfhpjkwrkf9ccfah62lhlcfpp2kv16jcwpp";
   };
 
-  patches = [ ./hl-H5LDpublic.patch ];
-
   passthru = {
     mpiSupport = (mpi != null);
     inherit mpi;
diff --git a/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch b/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch
deleted file mode 100644
index 7e091d04a579..000000000000
--- a/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/hl/src/CMakeLists.txt 2016-04-11 22:26:02.932898133 +0200
-+++ b/hl/src/CMakeLists.txt	2016-04-11 22:26:21.928234233 +0200
-@@ -24,6 +24,7 @@
-     ${HDF5_HL_SRC_SOURCE_DIR}/H5LTpublic.h
-     ${HDF5_HL_SRC_SOURCE_DIR}/H5PTpublic.h
-     ${HDF5_HL_SRC_SOURCE_DIR}/H5TBpublic.h
-+    ${HDF5_HL_SRC_SOURCE_DIR}/H5LDpublic.h
-     ${HDF5_HL_SRC_SOURCE_DIR}/hdf5_hl.h
- )
- 
