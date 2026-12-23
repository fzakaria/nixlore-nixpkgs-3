From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nng: switch from mbedtls to openssl
Date: Wed, 23 Dec 2026 20:22:24 +0000
Message-ID: <606618.patch.e4a50c498782@nixpkgs.nixlore.dev>
In-Reply-To: <606618@nixpkgs.nixlore.dev>
References: <606618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606618/commits/e4a50c498782b83ebab1e585ba07d2f206eccecb
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nng/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
index e0ed0dc62364..5dfdbb44b01a 100644
--- a/pkgs/by-name/nn/nng/package.nix
+++ b/pkgs/by-name/nn/nng/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  mbedtlsSupport ? true,
-  mbedtls,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,18 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-  ]
-  ++ lib.optionals mbedtlsSupport [ mbedtls ];
+    openssl
+  ];
 
-  buildInputs = lib.optionals mbedtlsSupport [ mbedtls ];
+  buildInputs = [ openssl ];
 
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
