From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aircrack-ng: remove withGcrypt option
Date: Sat, 19 Dec 2026 15:48:04 +0000
Message-ID: <604712.patch.aa9eaa3fe338@nixpkgs.nixlore.dev>
In-Reply-To: <604712@nixpkgs.nixlore.dev>
References: <604712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604712/commits/aa9eaa3fe3386dd077249666f87d669ad57ded29
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aircrack-ng/package.nix | 32 ++++++++++++-------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ai/aircrack-ng/package.nix b/pkgs/by-name/ai/aircrack-ng/package.nix
index ee6ec7cd52cc..be1c98e8b089 100644
--- a/pkgs/by-name/ai/aircrack-ng/package.nix
+++ b/pkgs/by-name/ai/aircrack-ng/package.nix
@@ -7,7 +7,6 @@
   autoreconfHook,
   pkg-config,
   openssl,
-  libgcrypt,
   cmocka,
   expect,
   sqlite,
@@ -32,7 +31,6 @@
 
   # options
   enableExperimental ? true,
-  useGcrypt ? false,
   enableAirolib ? true,
   enableRegex ? true,
   useAirpcap ? stdenv.hostPlatform.isCygwin,
@@ -70,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     (lib.withFeature enableExperimental "experimental")
-    (lib.withFeature useGcrypt "gcrypt")
     (lib.withFeatureAs useAirpcap "airpcap" airpcap-sdk)
   ];
 
@@ -79,20 +76,21 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     autoreconfHook
   ];
-  buildInputs =
-    lib.singleton (if useGcrypt then libgcrypt else openssl)
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libpcap
-      zlib
-      libnl
-      iw
-      ethtool
-      pciutils
-    ]
-    ++ lib.optional (stdenv.hostPlatform.isCygwin && stdenv.cc.isClang) libiconv
-    ++ lib.optional enableAirolib sqlite
-    ++ lib.optional enableRegex pcre2
-    ++ lib.optional useAirpcap airpcap-sdk;
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libpcap
+    zlib
+    libnl
+    iw
+    ethtool
+    pciutils
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isCygwin && stdenv.cc.isClang) libiconv
+  ++ lib.optional enableAirolib sqlite
+  ++ lib.optional enableRegex pcre2
+  ++ lib.optional useAirpcap airpcap-sdk;
 
   nativeCheckInputs = [
     cmocka
