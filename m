From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] amdapp-sdk: Update licenses
Date: Fri, 05 Apr 2013 18:24:32 +0000
Message-ID: <450.patch.be6a2f81a070@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/be6a2f81a07039cf67dc453aa1b419c5f2d158a9
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdapp-sdk/default.nix | 4 ++--
 pkgs/lib/licenses.nix                        | 6 ++++++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/amdapp-sdk/default.nix b/pkgs/development/misc/amdapp-sdk/default.nix
index 52b910f95750..34140a900462 100644
--- a/pkgs/development/misc/amdapp-sdk/default.nix
+++ b/pkgs/development/misc/amdapp-sdk/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, makeWrapper, perl, mesa, xorg }:
+{ stdenv, fetchurl, makeWrapper, perl, mesa, xorg }:
 
 stdenv.mkDerivation rec {
   version = "2.8";
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
     homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
-    license = "unfree";
+    license = stdenv.lib.licenses.amd;
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
diff --git a/pkgs/lib/licenses.nix b/pkgs/lib/licenses.nix
index 634a20e720a9..edcea0750f83 100644
--- a/pkgs/lib/licenses.nix
+++ b/pkgs/lib/licenses.nix
@@ -203,4 +203,10 @@
     fullName = "zlib license";
     url = http://www.gzip.org/zlib/zlib_license.html;
   };
+
+  amd = {
+    shortName = "amd";
+    fullName = "AMD License Agreement";
+    url = http://developer.amd.com/amd-license-agreement/;
+  };
 }
