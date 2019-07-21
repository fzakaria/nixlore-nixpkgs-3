From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] utsushi: minor nitpicks
Date: Sun, 21 Jul 2019 13:29:19 +0000
Message-ID: <65223.patch.f7d59142981e@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223/commits/f7d59142981ec89ad534ecfe752d5502ddafa8a3
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/utsushi/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index 8b885e767c83..b300b9f0d2a8 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -1,7 +1,6 @@
-{stdenv, fetchurl, autoreconfHook, boost, gtkmm2,
-pkg-config, libtool, udev, libjpeg, file, texlive,
-libusb, libtiff, imagemagick, sane-backends, tesseract,
-}:
+{ stdenv, fetchurl, autoreconfHook, boost, gtkmm2
+, pkg-config, libtool, udev, libjpeg, file, texlive
+, libusb, libtiff, imagemagick, sane-backends, tesseract }:
 
 /*
 Alternatively, this package could use the "community source" at 
@@ -24,6 +23,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     libtool
   ];
+
   buildInputs = [
     boost
     libusb
@@ -68,11 +68,11 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = {
-    description = "sane-utsushi backend for some epson scanners.";
+    description = "SANE utsushi backend for some Epson scanners";
     longDescription = ''
-        Imagescanv3 (aka utsushi) scanner driver.
-        Non free plugins are not included so no network support.
-        To use the sane backend, in /etc/nixos/configuration.nix:
+        ImageScanV3 (aka utsushi) scanner driver.
+        Non-free plugins are not included so no network support.
+        To use the SANE backend, in /etc/nixos/configuration.nix:
 
         hardware.sane = {
           enable = true;
