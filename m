From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] libnice: build with openssl
Date: Sat, 12 Dec 2026 15:19:14 +0000
Message-ID: <601400.patch.eb1184a13603@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/eb1184a13603b2864c479785c583efc6b450b866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151914.MPJFOCWk1iNtGnkekC2kQRm01zCZFkYigNM8qyWcrpY@z>

gnutls does not support PQC and is generally not that well maintained.
Upstream supports both openssl and gnutls, so use openssl.
---
 pkgs/by-name/li/libnice/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8a162fcbeb4f..670a7882577a 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -10,7 +10,7 @@
   glib,
   gupnp-igd,
   gst_all_1,
-  gnutls,
+  openssl,
   enableDocumentation ? stdenv.buildPlatform == stdenv.hostPlatform,
   gtk-doc,
   docbook_xsl,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
-    gnutls
+    openssl
     gupnp-igd
   ];
 
@@ -94,7 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
-  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
+  mesonFlags = [
+    (lib.mesonOption "crypto-library" "openssl")
+  ]
+  ++ lib.mapAttrsToList lib.mesonEnable {
     gtk_doc = enableDocumentation;
     introspection = withIntrospection;
 
