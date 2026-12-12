From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] gnutls: make libgnutls-dane optional
Date: Sat, 12 Dec 2026 15:19:37 +0000
Message-ID: <601400.patch.1c983ecb7ec6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/1c983ecb7ec65bad4a594dc1ea0367f3b71f87a8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151937.XgoOtSGVWZ1AW_kitDFSLyvSJIgbBmiAh2Ss-iqde6Y@z>

I doubt we have any consumers of libgnutls-dane in nixpkgs at the
moment. The only prominent users I could find were getdns and wget2,
both of which are built with openssl in nixpkgs.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/gn/gnutls/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 826bb4348ffe..20b468db82db 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -11,6 +11,7 @@
   libidn2,
   libiconv,
   texinfo,
+  withDane ? false,
   unbound,
   dns-root-data,
   gettext,
@@ -118,12 +119,15 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-default-trust-store-file=/etc/ssl/certs/ca-certificates.crt"
       "--with-default-trust-store-pkcs11=pkcs11:"
     ]
+    ++ lib.optionals withDane [
+      "--with-unbound-root-key-file=${dns-root-data}/root.key"
+    ]
     ++ [
       "--disable-dependency-tracking"
       "--enable-fast-install"
-      "--with-unbound-root-key-file=${dns-root-data}/root.key"
       (lib.withFeature withP11-kit "p11-kit")
       (lib.enableFeature cxxBindings "cxx")
+      (lib.enableFeature withDane "libdane")
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "--enable-ktls"
@@ -153,12 +157,12 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     gmp
     libunistring
-    unbound
     gettext
     libiconv
   ]
   ++ lib.optional withP11-kit p11-kit
-  ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers;
+  ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers
+  ++ lib.optionals withDane [ unbound ];
 
   nativeBuildInputs = [
     perl
