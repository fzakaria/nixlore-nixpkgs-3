From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: switch log encryption from ligcrypt to openssl
Date: Sat, 19 Dec 2026 13:57:25 +0000
Message-ID: <604665.patch.9bfb7cb8f09f@nixpkgs.nixlore.dev>
In-Reply-To: <604665@nixpkgs.nixlore.dev>
References: <604665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604665/commits/9bfb7cb8f09f7f470fead1f793f78e029759db55
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index a32f829377c2..0d3116a56236 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -32,8 +32,6 @@
   curl,
   withGnutls ? true,
   gnutls,
-  withGcrypt ? true,
-  libgcrypt,
   withLognorm ? true,
   liblognorm,
   withMaxminddb ? true,
@@ -94,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withUuid libuuid
   ++ lib.optional withCurl curl
   ++ lib.optional withGnutls gnutls
-  ++ lib.optional withGcrypt libgcrypt
   ++ lib.optional withLognorm liblognorm
   ++ lib.optional withOpenssl openssl
   ++ lib.optional withRelp librelp
@@ -140,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature withUuid "uuid")
     (lib.enableFeature withCurl "elasticsearch")
     (lib.enableFeature withGnutls "gnutls")
-    (lib.enableFeature withGcrypt "libgcrypt")
+    (lib.enableFeature false "libgcrypt")
     (lib.enableFeature true "rsyslogrt")
     (lib.enableFeature true "rsyslogd")
     (lib.enableFeature true "mail")
@@ -155,6 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature true "mmfields")
     (lib.enableFeature true "mmpstrucdata")
     (lib.enableFeature withOpenssl "mmrfc5424addhmac")
+    (lib.enableFeature withOpenssl "opensslcrypto")
     (lib.enableFeature withRelp "relp")
     (lib.enableFeature withKsi "ksi-ls12")
     (lib.enableFeature withLogging "liblogging-stdlog")
