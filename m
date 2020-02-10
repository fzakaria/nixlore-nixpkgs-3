From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openmpi: remove dependency on libfabric
Date: Mon, 10 Feb 2020 22:31:20 +0000
Message-ID: <79771.patch.11f5ef585cae@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/11f5ef585cae4b6b7fb6e2def90242ac98bdb099
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 33851ec31f2a..35cb03c22de2 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, gfortran, perl, libnl, libfabric, pmix, ucx
+{ stdenv, fetchurl, fetchpatch, gfortran, perl, libnl, pmix, ucx
 , rdma-core, zlib, numactl, libevent, hwloc, pkgsTargetTarget, symlinkJoin
 
 # Enable CUDA support
@@ -47,7 +47,7 @@ in stdenv.mkDerivation rec {
     find -name "Makefile.in" -exec sed -i "s/\`date\`/$ts/" \{} \;
   '';
 
-  buildInputs = with stdenv; [ gfortran zlib libfabric pmix ucx ]
+  buildInputs = with stdenv; [ gfortran zlib pmix ucx ]
     ++ lib.optionals isLinux [ libnl numactl ]
     ++ lib.optionals cudaSupport [ cudatoolkit ]
     ++ [ libevent hwloc ]
@@ -58,7 +58,6 @@ in stdenv.mkDerivation rec {
   configureFlags = with stdenv; [
     "--with-cma"
     "--with-hwloc=${hwloc.dev}"
-    "--with-ofi=${libfabric}"
     "--with-pmi=${pmix}"
     "--with-pmix=${pmix} --enable-install-libpmix"
     "--with-ucx=${ucx}"
