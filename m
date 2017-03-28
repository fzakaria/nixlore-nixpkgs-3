From: "Shawn Dellysse" <sdellysse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] messenger-for-desktop: style cleanup
Date: Tue, 28 Mar 2017 00:36:19 +0000
Message-ID: <24395.patch.219de501f65d@nixpkgs.nixlore.dev>
In-Reply-To: <24395@nixpkgs.nixlore.dev>
References: <24395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24395/commits/219de501f65dfcbfa76d8ef41a51a6af965c49df
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../messenger-for-desktop/default.nix                 | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
index ac59e2016db8..f12a14c5c926 100644
--- a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
@@ -3,11 +3,13 @@
   fontconfig, freetype, glib, gnome2, libnotify, nspr, nss, systemd, xorg
 }:
 
+with stdenv.lib;
+
 let
 
   version = "2.0.6";
 
-  rpath = stdenv.lib.makeLibraryPath [
+  rpath = makeLibraryPath [
     alsaLib
     atk
     cairo
@@ -64,8 +66,7 @@ in stdenv.mkDerivation {
 
     mv $out/usr/share $out/share
     mv $out/opt/messengerfordesktop $out/libexec
-    rmdir $out/usr
-    rm -rf $out/etc $out/usr $out/share/lintian
+    rmdir $out/usr $out/opt
 
     chmod -R g-w $out
 
@@ -92,9 +93,9 @@ in stdenv.mkDerivation {
       This is NOT an official product.
     '';
     homepage = https://messengerfordesktop.org;
-    license = stdenv.lib.licenses.mit;
+    license = licenses.mit;
     maintainers = [
-      stdenv.lib.maintainers.shawndellysse
+      maintainers.shawndellysse
     ];
     platforms = [
       "x86_64-linux"
