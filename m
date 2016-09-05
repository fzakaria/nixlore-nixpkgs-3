From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linphone: remove lime support
Date: Mon, 05 Sep 2016 23:07:24 +0000
Message-ID: <18334.patch.273898f4ba94@nixpkgs.nixlore.dev>
In-Reply-To: <18334@nixpkgs.nixlore.dev>
References: <18334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18334/commits/273898f4ba945216a803c7188265a76c67be3b73
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linphone stil uses polarssl, which was replaced by mbedTLS and is no
more available on NixOS.
Until this is fixed upstream we disable LIME (IM encryption).
---
 .../networking/instant-messengers/linphone/default.nix      | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 2df428a1eb46..e46151f1c0ec 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, intltool, pkgconfig, readline, openldap, cyrus_sasl, libupnp
-, zlib, libxml2, gtk2, libnotify, speex, ffmpeg, libX11, polarssl, libsoup, udev
+, zlib, libxml2, gtk2, libnotify, speex, ffmpeg, libX11, libsoup, udev
 , ortp, mediastreamer, sqlite, belle-sip, libosip, libexosip
 , mediastreamer-openh264, makeWrapper
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     readline openldap cyrus_sasl libupnp zlib libxml2 gtk2 libnotify speex ffmpeg libX11
-    polarssl libsoup udev ortp mediastreamer sqlite belle-sip libosip libexosip
+    libsoup udev ortp mediastreamer sqlite belle-sip libosip libexosip
   ];
 
   nativeBuildInputs = [ intltool pkgconfig makeWrapper ];
@@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-ldap"
     "--with-ffmpeg=${ffmpeg.dev}"
-    "--with-polarssl=${polarssl}"
-    "--enable-lime"
     "--enable-external-ortp"
     "--enable-external-mediastreamer"
   ];
