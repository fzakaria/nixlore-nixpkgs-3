From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openmpi: refactor
Date: Sat, 20 Jan 2018 00:21:12 +0000
Message-ID: <34065.patch.58765282f821@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065/commits/58765282f821216795a75c5cc130a75a02120df8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index c8cfec3ab2dd..3f764b1d8453 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -7,8 +7,6 @@
 , enablePrefix ? false
 }:
 
-with stdenv.lib;
-
 let
   majorVersion = "3.0";
   minorVersion = "0";
@@ -26,15 +24,15 @@ in stdenv.mkDerivation rec {
   '';
 
   buildInputs = with stdenv; [ gfortran zlib ]
-    ++ optional isLinux libnl
-    ++ optional (isLinux || isFreeBSD) rdma-core;
+    ++ lib.optional isLinux libnl
+    ++ lib.optional (isLinux || isFreeBSD) rdma-core;
 
   nativeBuildInputs = [ perl ];
 
-  configureFlags = []
-    ++ optional stdenv.isLinux  "--with-libnl=${libnl.dev}"
-    ++ optional enableSGE "--with-sge"
-    ++ optional enablePrefix "--enable-mpirun-prefix-by-default"
+  configureFlags = with stdenv; []
+    ++ lib.optional isLinux  "--with-libnl=${libnl.dev}"
+    ++ lib.optional enableSGE "--with-sge"
+    ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
     ;
 
   enableParallelBuilding = true;
@@ -45,7 +43,7 @@ in stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://www.open-mpi.org/;
     description = "Open source MPI-3 implementation";
     longDescription = "The Open MPI Project is an open source MPI-3 implementation that is developed and maintained by a consortium of academic, research, and industry partners. Open MPI is therefore able to combine the expertise, technologies, and resources from all across the High Performance Computing community in order to build the best MPI library available. Open MPI offers advantages for system and software vendors, application developers and computer science researchers.";
