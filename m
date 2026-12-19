From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: switch log encryption from ligcrypt to openssl
Date: Sat, 19 Dec 2026 13:57:25 +0000
Message-ID: <604665.patch.8b22b58f0479@nixpkgs.nixlore.dev>
In-Reply-To: <604665@nixpkgs.nixlore.dev>
References: <604665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604665/commits/8b22b58f0479b1950f51451cec7d8ba9dbecf0dc
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog-light/package.nix | 1 -
 pkgs/by-name/rs/rsyslog/package.nix       | 7 +++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rs/rsyslog-light/package.nix b/pkgs/by-name/rs/rsyslog-light/package.nix
index 5f259f18f168..7fb551f5ef0b 100644
--- a/pkgs/by-name/rs/rsyslog-light/package.nix
+++ b/pkgs/by-name/rs/rsyslog-light/package.nix
@@ -14,7 +14,6 @@ rsyslog.override {
   withUuid = false;
   withCurl = false;
   withGnutls = false;
-  withGcrypt = false;
   withLognorm = false;
   withMaxminddb = false;
   withOpenssl = false;
diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index a32f829377c2..37013cc35127 100644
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
@@ -155,6 +152,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature true "mmfields")
     (lib.enableFeature true "mmpstrucdata")
     (lib.enableFeature withOpenssl "mmrfc5424addhmac")
+    (lib.enableFeature withOpenssl "opensslcrypto")
+    (lib.enableFeature withOpenssl "openssl")
     (lib.enableFeature withRelp "relp")
     (lib.enableFeature withKsi "ksi-ls12")
     (lib.enableFeature withLogging "liblogging-stdlog")
