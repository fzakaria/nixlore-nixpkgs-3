From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] chromium: Add an install phase.
Date: Wed, 20 Jun 2012 11:04:19 +0000
Message-ID: <14.patch.38ddc6cef237@nixpkgs.nixlore.dev>
In-Reply-To: <14@nixpkgs.nixlore.dev>
References: <14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14/commits/38ddc6cef237b6f0ed1532c0d506d60419e3a85f
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tries to put pathes unte the same directory as the previous prebuilt
version of Chromium.
---
 .../networking/browsers/chromium/default.nix  | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3fb29081b5f7..af2e23a54071 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchsvn
+{ stdenv, fetchurl, fetchsvn, makeWrapper
 , python, perl, pkgconfig
 , nspr, nss, udev, bzip2
 , utillinux, alsaLib
@@ -33,6 +33,7 @@ in stdenv.mkDerivation rec {
   };
 
   buildInputs = [
+    makeWrapper
     python perl pkgconfig
     nspr nss udev bzip2
     utillinux alsaLib
@@ -84,6 +85,28 @@ in stdenv.mkDerivation rec {
     make CC=${gcc}/bin/gcc BUILDTYPE=Release library=shared_library chrome chrome_sandbox
   '';
 
+  installPhase = ''
+    mkdir -vp "$out/libexec/chrome"
+    cp -v "out/${buildType}/"*.pak "$out/libexec/chrome/"
+    cp -vR "out/${buildType}/locales" "out/${buildType}/resources" "$out/libexec/chrome/"
+
+    cp -v "out/${buildType}/chrome" "$out/libexec/chrome/chrome"
+
+    mkdir -vp "$out/bin"
+    makeWrapper "$out/libexec/chrome/chrome" "$out/bin/chrome"
+
+    mkdir -vp "$out/share/man/man1"
+    cp -v "out/${buildType}/chrome.1" "$out/share/man/man1/chrome.1"
+
+    for icon_file in chrome/app/theme/chromium/product_logo_*[0-9].png; do
+      num_and_suffix="''${icon_file##*logo_}"
+      icon_size="''${num_and_suffix%.*}"
+      logo_output_path="$out/share/icons/hicolor/''${icon_size}x''${icon_size}/apps"
+      mkdir -vp "$logo_output_path"
+      cp -v "$icon_file" "$logo_output_path/chrome.png"
+    done
+  '';
+
   meta =  with stdenv.lib; {
     description = "Chromium, an open source web browser";
     homepage = http://www.chromium.org/;
