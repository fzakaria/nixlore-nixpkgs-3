From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] HDF5: Add support for C++ bindings - disable by default - Enforce to disable parallel mode when c++ bindings are enabled due to conflict between them
Date: Fri, 12 Jun 2015 22:01:44 +0000
Message-ID: <8316.patch.282be36e2eb2@nixpkgs.nixlore.dev>
In-Reply-To: <8316@nixpkgs.nixlore.dev>
References: <8316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8316/commits/282be36e2eb2e66b55db554f8f7188884f2c20b3
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index bcfca5fddb5d..27bc13a8b3f3 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -4,8 +4,13 @@
 , zlib ? null
 , szip ? null
 , mpi ? null
+, cxx ? false
 , enableShared ? true
 }:
+
+# C++ bindings are incompatible with mpi parallel mode 
+assert cxx -> mpi == null;
+
 stdenv.mkDerivation rec {
   version = "1.8.14";
   name = "hdf5-${version}";
@@ -13,6 +18,8 @@ stdenv.mkDerivation rec {
     url = "http://www.hdfgroup.org/ftp/HDF5/releases/hdf5-${version}/src/hdf5-${version}.tar.gz";
     sha256 = "0f86gv32pjrrphvamgims1dd7f3bp46hjarbcdy8k4gmyzpgxghx";
  };
+ 
+
 
   passthru = {
     mpiSupport = (mpi != null);
@@ -29,6 +36,7 @@ stdenv.mkDerivation rec {
   configureFlags = "
     ${if szip != null then "--with-szlib=${szip}" else ""}
     ${if mpi != null then "--enable-parallel" else ""}
+    ${if cxx then "--enable-cxx" else ""}
     ${if enableShared then "--enable-shared" else ""}
   ";
   
