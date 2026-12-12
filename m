From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] libjcat: build with openssl
Date: Sat, 12 Dec 2026 15:19:30 +0000
Message-ID: <601400.patch.33d259e9f7fe@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/33d259e9f7fe77d25d5522f709e419e3d8cea6b4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151930.AZZhgXF3HjztSIe6L4rbTjn-k549tiPSrZkyZ2N0pdk@z>

gnutls bad, and also the tests break for some reason.
---
 pkgs/by-name/li/libjcat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libjcat/package.nix b/pkgs/by-name/li/libjcat/package.nix
index 2790e7ab2729..b3294c7503c7 100644
--- a/pkgs/by-name/li/libjcat/package.nix
+++ b/pkgs/by-name/li/libjcat/package.nix
@@ -13,6 +13,7 @@
   gtk-doc,
   meson,
   ninja,
+  openssl,
   pkg-config,
   python3,
   nixosTests,
@@ -59,13 +60,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     json-glib
-    gnutls
+    openssl
     gpgme
   ];
 
   mesonFlags = [
     "-Dgtkdoc=true"
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+    "-Dgnutls_pkcs7=false"
+    "-Dopenssl_pkcs7=true"
   ];
 
   doCheck = true;
