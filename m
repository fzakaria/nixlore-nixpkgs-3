From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] l8w8jwt: 2.5.0 -> 2.8.0
Date: Wed, 30 Dec 2026 10:22:55 +0000
Message-ID: <609379.patch.25c88560898e@nixpkgs.nixlore.dev>
In-Reply-To: <609379@nixpkgs.nixlore.dev>
References: <609379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609379/commits/25c88560898eb855705065e29fff98ab979547c1
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/l8/l8w8jwt/fix-gcc15.patch | 29 -------------------------
 pkgs/by-name/l8/l8w8jwt/package.nix     | 24 ++++++++++----------
 2 files changed, 12 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/l8/l8w8jwt/fix-gcc15.patch

diff --git a/pkgs/by-name/l8/l8w8jwt/fix-gcc15.patch b/pkgs/by-name/l8/l8w8jwt/fix-gcc15.patch
deleted file mode 100644
index d2b7743d785f..000000000000
--- a/pkgs/by-name/l8/l8w8jwt/fix-gcc15.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/lib/mbedtls/library/ssl_tls13_keys.c b/lib/mbedtls/library/ssl_tls13_keys.c
-index dbc703a6c124961cfe38973ed4a0cae4867ba870..51afb044ccf3892bd0d69ec06b1f0ab0d15c287d 100644
---- a/lib/mbedtls/library/ssl_tls13_keys.c
-+++ b/lib/mbedtls/library/ssl_tls13_keys.c
-@@ -80,7 +80,8 @@ struct mbedtls_ssl_tls13_labels_struct const mbedtls_ssl_tls13_labels =
-  *            the HkdfLabel structure on success.
-  */
- 
--static const char tls13_label_prefix[6] = "tls13 ";
-+/* We need to tell the compiler that we meant to leave out the null character. */
-+static const char tls13_label_prefix[6] __attribute__ ((nonstring)) = "tls13 ";
- 
- #define SSL_TLS1_3_KEY_SCHEDULE_HKDF_LABEL_LEN(label_len, context_len) \
-     (2                     /* expansion length           */ \
-diff --git a/lib/mbedtls/library/ssl_tls13_keys.h b/lib/mbedtls/library/ssl_tls13_keys.h
-index 14f6e4876c64b7562eef7de589f92c1fd84b190a..f6d02b522a5e3f4a6f6802ae7655dee07218f8d1 100644
---- a/lib/mbedtls/library/ssl_tls13_keys.h
-+++ b/lib/mbedtls/library/ssl_tls13_keys.h
-@@ -40,8 +40,9 @@
- 
- #if defined(MBEDTLS_SSL_PROTO_TLS1_3)
- 
-+/* We need to tell the compiler that we meant to leave out the null character. */
- #define MBEDTLS_SSL_TLS1_3_LABEL(name, string)       \
--    const unsigned char name    [sizeof(string) - 1];
-+    const unsigned char name    [sizeof(string) - 1] __attribute__ ((nonstring));
- 
- union mbedtls_ssl_tls13_labels_union {
-     MBEDTLS_SSL_TLS1_3_LABEL_LIST
diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
index f40bd211bd31..22581595818b 100644
--- a/pkgs/by-name/l8/l8w8jwt/package.nix
+++ b/pkgs/by-name/l8/l8w8jwt/package.nix
@@ -3,27 +3,32 @@
   stdenv,
   fetchFromCodeberg,
   cmake,
+  perl,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "l8w8jwt";
-  version = "2.5.0";
+  version = "2.8.0";
 
   src = fetchFromCodeberg {
     owner = "GlitchedPolygons";
     repo = "l8w8jwt";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-aR3r84AYvCNx3jm9lB1qtbbEh9rU3LTkI+TK9LPQaPk=";
+    hash = "sha256-KCy7np1/K+DrrEfn8NVV2uP1Hogy0NVbhamDzhRP3sU=";
   };
 
-  patches = [
-    # adapted from https://github.com/Mbed-TLS/mbedtls/commit/79b513894a28718604f7cb531380bfea0354844f
-    ./fix-gcc15.patch
+  nativeBuildInputs = [
+    cmake
+    perl
+    # vendored mbedtls 4.x generates sources at build time with Python scripts
+    (python3.withPackages (ps: [
+      ps.jinja2
+      ps.jsonschema
+    ]))
   ];
 
-  nativeBuildInputs = [ cmake ];
-
   cmakeFlags = [
     "-DL8W8JWT_PACKAGE=On"
     (lib.cmakeBool "L8W8JWT_ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
@@ -51,11 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postPatch = ''
-    substituteInPlace lib/chillbuff/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     description = "Minimal, OpenSSL-less and super lightweight JWT library written in C";
     homepage = "https://codeberg.org/GlitchedPolygons/l8w8jwt";
