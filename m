From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/49] libdatovka: modernize, remove libgcrypt
Date: Mon, 21 Dec 2026 09:32:10 +0000
Message-ID: <605404.patch.325d45c4bc5f@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/325d45c4bc5f7d42018d52bd57adb0dd8240b0bc
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libdatovka/libdatovka-deprecated-fn-curl.patch  | 11 -----------
 pkgs/by-name/li/libdatovka/package.nix              | 13 ++++---------
 2 files changed, 4 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/li/libdatovka/libdatovka-deprecated-fn-curl.patch

diff --git a/pkgs/by-name/li/libdatovka/libdatovka-deprecated-fn-curl.patch b/pkgs/by-name/li/libdatovka/libdatovka-deprecated-fn-curl.patch
deleted file mode 100644
index b63f850c7d71..000000000000
--- a/pkgs/by-name/li/libdatovka/libdatovka-deprecated-fn-curl.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- libdatovka-v0.2.1/configure.ac	2021-11-03 13:33:03.000000000 +0100
-+++ libdatovka-v0.2.1-patched/configure.ac	2023-01-18 11:44:25.647566474 +0100
-@@ -46,6 +46,8 @@
-                 [Define if you want include debugging code])
-       )
- 
-+CFLAGS="${CFLAGS} -Wno-error=deprecated-declarations"
-+
- AC_CHECK_DECL([_WIN32])
- AM_CONDITIONAL([WIN32], [test "$ac_cv_have_decl__WIN32" = "yes"])
- 
diff --git a/pkgs/by-name/li/libdatovka/package.nix b/pkgs/by-name/li/libdatovka/package.nix
index c0900c2922d5..f7eea898df4a 100644
--- a/pkgs/by-name/li/libdatovka/package.nix
+++ b/pkgs/by-name/li/libdatovka/package.nix
@@ -5,11 +5,9 @@
   pkg-config,
   fetchurl,
   expat,
-  gpgme,
-  libgcrypt,
+  openssl,
   libxml2,
   libxslt,
-  gnutls,
   curl,
   docbook_xsl,
 }:
@@ -23,12 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-pct+COy7ibyNtwB8l/vDnEHBUEihlo5OaoXWXVRJBrQ=";
   };
 
-  patches = [
-    ./libdatovka-deprecated-fn-curl.patch
-  ];
+  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
   configureFlags = [
     "--with-docbook-xsl-stylesheets=${docbook_xsl}/xml/xsl/docbook"
+    "--enable-openssl-backend"
   ];
 
   nativeBuildInputs = [
@@ -37,11 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     expat
-    gpgme
-    libgcrypt
+    openssl
     libxml2
     libxslt
-    gnutls
     curl
     docbook_xsl
   ];
