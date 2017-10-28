From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] libssh2: Enable cross-compiling
Date: Sat, 28 Oct 2017 00:07:02 +0000
Message-ID: <30882.patch.8159f5069e4e@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/8159f5069e4eda6f890b38d35d59cf5f32c3cf86
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libssh2/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libssh2/default.nix b/pkgs/development/libraries/libssh2/default.nix
index 4d754dc80866..aa8fe186b015 100644
--- a/pkgs/development/libraries/libssh2/default.nix
+++ b/pkgs/development/libraries/libssh2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurlBoot, openssl, zlib, windows
+{ stdenv, lib, fetchurlBoot, openssl, zlib, windows
 , hostPlatform
 }:
 
@@ -29,6 +29,14 @@ stdenv.mkDerivation rec {
     '';
   };
 
+  # Hack: when cross-compiling we need to manually add rpaths to ensure that
+  # the linker can find find zlib and openssl when linking the testsuite.
+  NIX_LDFLAGS =
+    if stdenv.hostPlatform != stdenv.buildPlatform
+    then '' -rpath-link ${lib.getLib zlib}/lib
+            -rpath-link ${lib.getLib openssl}/lib ''
+    else null;
+
   meta = {
     description = "A client-side C library implementing the SSH2 protocol";
     homepage = http://www.libssh2.org;
