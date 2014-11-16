From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated hdf5 to version HDF5-1.8.14
Date: Sun, 16 Nov 2014 08:32:27 +0000
Message-ID: <5000.patch.79fc5bde4836@nixpkgs.nixlore.dev>
In-Reply-To: <5000@nixpkgs.nixlore.dev>
References: <5000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5000/commits/79fc5bde4836671f2bf027c2bb0b5767d0c58707
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 5cdc468c2a5a..3eea2fc9190f 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -7,12 +7,12 @@
 , enableShared ? true
 }:
 stdenv.mkDerivation rec {
-  version = "1.8.13";
-  name = "hdf5-${version}-patch1";
+  version = "1.8.14";
+  name = "hdf5-${version}";
   src = fetchurl {
     url = "http://www.hdfgroup.org/ftp/HDF5/current/src/hdf5-${version}.tar.gz";
-    sha256 = "1h9qdl321gzm3ihdhlijbl9sh9qcdrw94j7izg64yfqhxj7b7xl2";  			
-  };
+    sha256 = "0f86gv32pjrrphvamgims1dd7f3bp46hjarbcdy8k4gmyzpgxghx";
+ };
 
   passthru = {
     mpiSupport = (mpi != null);
