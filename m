From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: remove scp support via libssh2
Date: Mon, 28 Dec 2026 16:45:49 +0000
Message-ID: <608572.patch.65b189e61ca0@nixpkgs.nixlore.dev>
In-Reply-To: <608572@nixpkgs.nixlore.dev>
References: <608572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608572/commits/65b189e61ca04eb7682dba0f2dbd6e0809a5ce58
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix       | 7 -------
 pkgs/by-name/ha/hashlink/package.nix          | 4 ++--
 pkgs/by-name/li/libssh2/package.nix           | 1 -
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 1 -
 pkgs/top-level/all-packages.nix               | 4 ----
 5 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index c1df737cb35b..052ca7bef85f 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -47,8 +47,6 @@
   openssl,
   pslSupport ? false,
   libpsl,
-  scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin,
-  libssh2,
   rustlsSupport ? false,
   rustls-ffi,
   zlibSupport ? true,
@@ -177,7 +175,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional ldapSupport openldap
     ++ lib.optional opensslSupport openssl
     ++ lib.optional pslSupport libpsl
-    ++ lib.optional scpSupport libssh2
     ++ lib.optional rustlsSupport rustls-ffi
     ++ lib.optional zlibSupport zlib
     ++ lib.optional zstdSupport zstd;
@@ -208,7 +205,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeatureAs gnutlsSupport "gnutls" (lib.getDev gnutls))
     (lib.withFeatureAs idnSupport "libidn2" (lib.getDev libidn2))
     (lib.withFeatureAs opensslSupport "openssl" (lib.getDev openssl))
-    (lib.withFeatureAs scpSupport "libssh2" (lib.getDev libssh2))
   ]
   ++ lib.optional gssSupport "--with-gssapi=${lib.getDev libkrb5}"
   # For the 'urandom', maybe it should be a cross-system option
@@ -254,9 +250,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Install completions
     make -C scripts install
   ''
-  + lib.optionalString scpSupport ''
-    sed '/^dependency_libs/s|${lib.getDev libssh2}|${lib.getLib libssh2}|' -i "$out"/lib/*.la
-  ''
   + lib.optionalString gnutlsSupport ''
     ln $out/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libcurl-gnutls${stdenv.hostPlatform.extensions.sharedLibrary}
     ln $out/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libcurl-gnutls${stdenv.hostPlatform.extensions.sharedLibrary}.4
diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index a116f0677d4d..5ffc8efbda5b 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -10,7 +10,7 @@
   libjpeg_turbo,
   libuv,
   libvorbis,
-  mbedtls,
+  mbedtls_4,
   openal,
   SDL2,
   sqlite,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libpng
     libuv
     libvorbis
-    mbedtls
+    mbedtls_4
     openal
     SDL2
     sqlite
diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 1e2299e9075e..9af99278e378 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
       mc
       vlc
       ;
-    curl = (curl.override { scpSupport = true; }).tests.withCheck;
   };
 
   __structuredAttrs = true;
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 62d33be678c3..2f48baca0656 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
       curl_ = curlMinimal.override (prevArgs: {
         gssSupport = false;
         http2Support = false;
-        scpSupport = false;
       });
 
       unpackScript = writeText "bootstrap-tools-unpack.sh" ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f114bf4634a..d43c5ad8c650 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -576,10 +576,6 @@ with pkgs;
             };
             inherit perl;
           };
-          libssh2 = buildPackages.libssh2.override {
-            fetchurl = stdenv.fetchurlBoot;
-            inherit zlib openssl;
-          };
           # On darwin, libkrb5 needs bootstrap_cmds which would require
           # converting many packages to fetchurl_boot to avoid evaluation cycles.
           # So turn gssSupport off there, and on Windows.
