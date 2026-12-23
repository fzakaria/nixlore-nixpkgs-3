From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nng: switch from mbedtls to openssl
Date: Wed, 23 Dec 2026 20:22:24 +0000
Message-ID: <606618.patch.8214cb130873@nixpkgs.nixlore.dev>
In-Reply-To: <606618@nixpkgs.nixlore.dev>
References: <606618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606618/commits/8214cb130873aa00227dc9c170646a036a5da330
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/base.nix  |  3 ---
 pkgs/by-name/nn/nng/package.nix | 13 +++++--------
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index d5d971dd3154..923de3c7c84a 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -142,9 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     unixodbc
     opencascade-occt
     protobuf_29
-
-    # This would otherwise cause a linking requirement for mbedtls.
-    (nng.override { mbedtlsSupport = false; })
   ]
   ++ optionals (!stable && !testing) [
     glslang
diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
index e0ed0dc62364..426b8c3c3ee0 100644
--- a/pkgs/by-name/nn/nng/package.nix
+++ b/pkgs/by-name/nn/nng/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  mbedtlsSupport ? true,
-  mbedtls,
+  openssl_4_1,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,18 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-  ]
-  ++ lib.optionals mbedtlsSupport [ mbedtls ];
+    openssl_4_1
+  ];
 
-  buildInputs = lib.optionals mbedtlsSupport [ mbedtls ];
+  buildInputs = [ openssl_4_1 ];
 
   cmakeFlags = [
     "-G Ninja"
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-  ]
-  ++ lib.optionals mbedtlsSupport [
-    "-DMBEDTLS_ROOT_DIR=${mbedtls}"
     "-DNNG_ENABLE_TLS=ON"
+    "-DNNG_TLS_ENGINE=openssl"
   ];
 
   meta = {
