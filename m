From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] balsa: 2.5.9 -> 2.6.1
Date: Thu, 14 May 2020 00:49:00 +0000
Message-ID: <87777.patch.d56c2a0b24ae@nixpkgs.nixlore.dev>
In-Reply-To: <87777@nixpkgs.nixlore.dev>
References: <87777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87777/commits/d56c2a0b24ae92cdab3c19f054ae15e743ec376c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove --with-gpgme as gpg is fixed build requirement now.
---
 .../networking/mailreaders/balsa/default.nix          | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/balsa/default.nix b/pkgs/applications/networking/mailreaders/balsa/default.nix
index bb4e16d17b6a..055aa15b2ec8 100644
--- a/pkgs/applications/networking/mailreaders/balsa/default.nix
+++ b/pkgs/applications/networking/mailreaders/balsa/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchurl
 , glib
-, gmime
+, gmime3
 , gnutls
 , gobject-introspection
 , gpgme
@@ -11,6 +11,7 @@
 , intltool
 , libcanberra-gtk3
 , libesmtp
+, libical
 , libnotify
 , libsecret
 , openssl
@@ -21,11 +22,11 @@
 
 stdenv.mkDerivation rec {
   pname = "balsa";
-  version = "2.5.9";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "https://pawsa.fedorapeople.org/balsa/${pname}-${version}.tar.bz2";
-    sha256 = "19gs1qfvbk9qx4rjmgrmvid00kl9k153zjjx8zjii2lz09w7g19i";
+    sha256 = "1xkxx801p7sbfkn0bh3cz85wra4xf1z1zhjqqc80z1z1nln7fhb4";
   };
 
   nativeBuildInputs = [
@@ -37,7 +38,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    gmime
+    gmime3
     gnutls
     gpgme
     gtk3
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     gtkspell3
     libcanberra-gtk3
     libesmtp
+    libical
     libnotify
     libsecret
     openssl
@@ -53,7 +55,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-canberra"
-    "--with-gpgme"
     "--with-gtksourceview"
     "--with-libsecret"
     "--with-ssl"
