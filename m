From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janus-gateway: switch from boringssl to openssl
Date: Tue, 29 Dec 2026 00:56:24 +0000
Message-ID: <608753.patch.d64db6bf0b99@nixpkgs.nixlore.dev>
In-Reply-To: <608753@nixpkgs.nixlore.dev>
References: <608753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608753/commits/d64db6bf0b99528a0f9810751579fd359545fe0d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janus-gateway/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/janus-gateway/package.nix b/pkgs/by-name/ja/janus-gateway/package.nix
index 9c21afbf9c57..86394533ba8d 100644
--- a/pkgs/by-name/ja/janus-gateway/package.nix
+++ b/pkgs/by-name/ja/janus-gateway/package.nix
@@ -9,7 +9,7 @@
   libconfig,
   libnice,
   jansson,
-  boringssl,
+  openssl,
   zlib,
   srtp,
   libuv,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libconfig
     libnice
     jansson
-    boringssl
+    openssl
     zlib
     srtp
     libuv
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   configureFlags = [
-    "--enable-boringssl=${lib.getDev boringssl}"
     "--enable-libsrtp2"
     "--enable-turn-rest-api"
     "--enable-json-logger"
@@ -79,13 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-post-processing"
   ];
 
-  makeFlags = [
-    "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
-    # Linking with CXX because boringssl static libraries depend on C++ stdlib.
-    # Upstream issue: https://www.github.com/meetecho/janus-gateway/issues/3456
-    "CCLD=${stdenv.cc.targetPrefix}c++"
-  ];
-
   outputs = [
     "out"
     "dev"
