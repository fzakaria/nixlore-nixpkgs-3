From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: 3.2 -> 3.3
Date: Tue, 18 Feb 2020 04:52:33 +0000
Message-ID: <80405.patch.ddf814fd02b6@nixpkgs.nixlore.dev>
In-Reply-To: <80405@nixpkgs.nixlore.dev>
References: <80405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80405/commits/ddf814fd02b640d6ed8dc19af88935b3e4f7a540
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index dbf1a098f1f7..45d4e7b98c63 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, fetchpatch, cmake, nasm, numactl
 , numaSupport ? stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64)  # Enabled by default on NUMA platforms
 , debugSupport ? false # Run-time sanity checks (debugging)
-, highbitdepthSupport ? false # false=8bits per channel, true=10/12bits per channel
+, highbitdepthSupport ? true # false=8bits per channel, true=10/12bits per channel
 , werrorSupport ? false # Warnings as errors
 , ppaSupport ? false # PPA profiling instrumentation
 , vtuneSupport ? false # Vtune profiling instrumentation
@@ -17,14 +17,15 @@ in
 
 stdenv.mkDerivation rec {
   pname = "x265";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchurl {
     urls = [
+      "https://bitbucket.org/multicoreware/x265/downloads/x265_${version}.tar.gz"
       "https://get.videolan.org/x265/x265_${version}.tar.gz"
       "ftp://ftp.videolan.org/pub/videolan/x265/x265_${version}.tar.gz"
     ];
-    sha256 = "0fqkhfhr22gzavxn60cpnj3agwdf5afivszxf3haj5k1sny7jk9n";
+    sha256 = "170b61cgpcs5n35qps0p40dqs1q81vkgagzbs4zv7pzls6718vpj";
   };
 
   enableParallelBuilding = true;
