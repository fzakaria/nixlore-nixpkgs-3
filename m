From: "silvester" <silvester@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dejadup init:34.2. Some changes concerning vala and Shebangs.
Date: Fri, 19 Aug 2016 09:55:20 +0000
Message-ID: <17844.patch.da55e074c10c@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844/commits/da55e074c10cb0ba6a0065ba3f45ad3183440ea9
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/dejadup/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/backup/dejadup/default.nix b/pkgs/applications/backup/dejadup/default.nix
index 4af1cdc4099a..661a195b4763 100644
--- a/pkgs/applications/backup/dejadup/default.nix
+++ b/pkgs/applications/backup/dejadup/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, cmake, pkgconfig, vala, 
+{ stdenv, fetchurl, cmake, pkgconfig, vala_0_32, 
   gettext, gnome3, libnotify, intltool, itstool, 
-  glib, gtk3, packagekit, libsecret, ... }:
+  glib, gtk3, packagekit, libsecret }:
 
 stdenv.mkDerivation rec {
   name = "dejadup-${version}";
@@ -11,8 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "ff30732f28233e2422d069f1769a725d4a39c91a279c3bf885c4162fd85818bb";
   };
 
+  # /usr/bin/perl hardcoded.
+  patchPhase = ''
+    patchShebangs .
+  '';
+
+  # couldn't find gio/gdesktopappinfo.h
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
   doCheck = true;
-  buildInputs = [ cmake pkgconfig vala gettext libnotify 
+  buildInputs = [ cmake pkgconfig vala_0_32 gettext libnotify 
                   gnome3.libpeas intltool itstool glib gtk3 
                   packagekit libsecret ];
 
