From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 1.10.45 -> 5.3.5
Date: Fri, 07 Feb 2020 19:34:08 +0000
Message-ID: <79472.patch.00964d0c421b@nixpkgs.nixlore.dev>
In-Reply-To: <79472@nixpkgs.nixlore.dev>
References: <79472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79472/commits/00964d0c421b81bc2fb728be5ab52dc9f7d243ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Schaefer <git@danielschaefer.me>
---
 .../networking/super-productivity/default.nix | 31 ++++++++-----------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/super-productivity/default.nix b/pkgs/applications/networking/super-productivity/default.nix
index c5ff090a8076..e31336fe3a14 100644
--- a/pkgs/applications/networking/super-productivity/default.nix
+++ b/pkgs/applications/networking/super-productivity/default.nix
@@ -1,15 +1,15 @@
 { stdenv, fetchurl, dpkg, makeWrapper
 , alsaLib, atk, cairo, cups, curl, dbus, expat, fontconfig, freetype, glib
-, gnome2, gtk3, gdk-pixbuf, libnotify, libxcb, nspr, nss, pango
-, systemd, xorg, xprintidle-ng }:
+, gnome2, gtk3, gdk-pixbuf, libnotify, libxcb, libuuid, nspr, nss, pango
+, systemd, xorg, xprintidle-ng, at_spi2_atk, at-spi2-core
+}:
 
 let
-
-  version = "1.10.45";
-
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
     atk
+    at_spi2_atk
+    at-spi2-core
     cairo
     cups
     curl
@@ -24,6 +24,7 @@ let
     pango
     libnotify
     libxcb
+    libuuid
     nspr
     nss
     stdenv.cc.cc
@@ -43,20 +44,14 @@ let
     xorg.libXScrnSaver
   ] + ":${stdenv.cc.cc.lib}/lib64";
 
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity_${version}_amd64.deb";
-        sha256 = "0jfi0lfijnhij9jvkhxgyvq8m1jzaym8n1c7707fv3hjh1h0vxn1";
-      }
-    else
-      throw "super-productivity is not supported on ${stdenv.hostPlatform.system}";
-
-in stdenv.mkDerivation {
+in stdenv.mkDerivation rec {
   pname = "super-productivity";
-  inherit version;
+  version = "5.3.5";
 
-  inherit src;
+  src = fetchurl {
+    url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity_${version}_amd64.deb";
+    sha256 = "1wq5kp5m6qmf2kzljhz4c2q0m22sa3ibjzfip9ww1lflws7pk8w9";
+  };
 
   buildInputs = [
     dpkg
@@ -98,7 +93,7 @@ in stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "To Do List / Time Tracker with Jira Integration.";
-    homepage = https://super-productivity.com;
+    homepage = "https://super-productivity.com";
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ offline ];
