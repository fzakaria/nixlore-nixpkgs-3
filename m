From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: fix OpenBSD and static BSD builds
Date: Mon, 21 Dec 2026 05:20:37 +0000
Message-ID: <605345.patch.804ad17a57cf@nixpkgs.nixlore.dev>
In-Reply-To: <605345@nixpkgs.nixlore.dev>
References: <605345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605345/commits/804ad17a57cf48488440b594474ecdc1d97c6c37
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ng/ngtcp2/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2/package.nix b/pkgs/by-name/ng/ngtcp2/package.nix
index b3be9612b843..e9ea7b00349c 100644
--- a/pkgs/by-name/ng/ngtcp2/package.nix
+++ b/pkgs/by-name/ng/ngtcp2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
+  pkg-config,
   brotli,
   libev,
   nghttp3,
@@ -27,7 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  # FindOpenSSL needs pkg-config to pick up -pthread for static BSD builds.
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isBSD && stdenv.hostPlatform.isStatic) pkg-config;
+
   buildInputs = [
     brotli
     libev
@@ -41,11 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # The examples try to link against `ngtcp2_crypto_ossl` and `ngtcp2` libraries.
     # This works in the dynamic case where the targets have the same name, but not here where they're suffixed with `_static`.
-    # Also, the examples depend on Linux-specific APIs, so we avoid them on FreeBSD/Cygwin too.
+    # The examples also use socket options like IP_PKTINFO that aren't available everywhere.
     (lib.cmakeBool "ENABLE_LIB_ONLY" (
       stdenv.hostPlatform.isStatic
-      || stdenv.hostPlatform.isFreeBSD
-      || stdenv.hostPlatform.isNetBSD
+      || stdenv.hostPlatform.isBSD
       || stdenv.hostPlatform.isCygwin
       || stdenv.hostPlatform.isWindows
     ))
