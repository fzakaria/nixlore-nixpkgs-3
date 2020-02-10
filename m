From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] exodus: adding at-spi2-core dependency
Date: Mon, 10 Feb 2020 15:29:32 +0000
Message-ID: <79739.patch.0dfcfe13d443@nixpkgs.nixlore.dev>
In-Reply-To: <79739@nixpkgs.nixlore.dev>
References: <79739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79739/commits/0dfcfe13d443d6c8ad1f1e0a4afc2a282cfa78ef
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/exodus/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 4a8aa0b56afb..f6eda0203374 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, unzip, glib, systemd, nss, nspr, gtk3-x11, gnome2,
 atk, cairo, gdk-pixbuf, xorg, xorg_sys_opengl, utillinux, alsaLib, dbus, at-spi2-atk,
-cups, vivaldi-ffmpeg-codecs, libpulseaudio }:
+cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core }:
 
 stdenv.mkDerivation rec {
   pname = "exodus";
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
       alsaLib
       dbus.lib
       at-spi2-atk
+      at-spi2-core
       cups.lib
       libpulseaudio
       systemd
