From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/64] mxnet: 1.2.1 -> 1.3.1
Date: Thu, 10 Jan 2019 15:21:50 +0000
Message-ID: <53760.patch.5edbf042c2e5@nixpkgs.nixlore.dev>
In-Reply-To: <53760@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760/commits/5edbf042c2e549515e8a62d6c9f48b4f9d1bf2a8
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mxnet/default.nix             | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
index 990d3f1a5d59..4acec03f43fd 100644
--- a/pkgs/applications/science/math/mxnet/default.nix
+++ b/pkgs/applications/science/math/mxnet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, bash, cmake
+{ stdenv, lib, fetchgit, bash, cmake
 , opencv, gtest, openblas, liblapack, perl
 , cudaSupport ? false, cudatoolkit, nvidia_x11
 , cudnnSupport ? false, cudnn
@@ -8,14 +8,12 @@ assert cudnnSupport -> cudaSupport;
 
 stdenv.mkDerivation rec {
   name = "mxnet-${version}";
-  version = "1.2.1";
-
-  # Fetching from git does not work at the time (1.2.1) due to an
-  # incorrect hash in one of the submodules. The provided tarballs
-  # contain all necessary sources.
-  src = fetchurl {
-    url = "https://github.com/apache/incubator-mxnet/releases/download/${version}/apache-mxnet-src-${version}-incubating.tar.gz";
-    sha256 = "053zbdgs4j8l79ipdz461zc7wyfbfcflmi5bw7lj2q08zm1glnb2";
+  version = "1.3.1";
+
+  src = fetchgit {
+    url = "https://github.com/apache/incubator-mxnet";
+    rev = "1.3.1";
+    sha256 = "06vk4q7bh17sjhnr72bzmggcqlp2injnsah5yflklg360p7vpijj";
   };
 
   nativeBuildInputs = [ cmake perl ];
@@ -44,6 +42,8 @@ stdenv.mkDerivation rec {
     rm "$out"/lib/*.a
   '';
 
+  NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";
+
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
