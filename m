From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rox_filer: fix licences, url and optimize
Date: Fri, 02 Dec 2016 10:26:06 +0000
Message-ID: <20854.patch.f12aa2ab439a@nixpkgs.nixlore.dev>
In-Reply-To: <20854@nixpkgs.nixlore.dev>
References: <20854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20854/commits/f12aa2ab439a75f0419760a27dd88506308901ef
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/rox/rox-filer/default.nix | 9 ++++-----
 pkgs/top-level/all-packages.nix         | 1 -
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/rox/rox-filer/default.nix b/pkgs/desktops/rox/rox-filer/default.nix
index a9502e3ee248..e7edfd62151b 100644
--- a/pkgs/desktops/rox/rox-filer/default.nix
+++ b/pkgs/desktops/rox/rox-filer/default.nix
@@ -1,5 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, perl, libxml2, libglade, gtk, libSM,
-  shared_mime_info, intltool, gettext, gcc, vim, hicolor_icon_theme }:
+{ stdenv, fetchurl, pkgconfig, libxml2, gtk, libSM, shared_mime_info, hicolor_icon_theme }:
 
 let
   version = "2.11";
@@ -8,11 +7,11 @@ in stdenv.mkDerivation {
   inherit name;
 
   src = fetchurl {
-    url = http://downloads.sourceforge.net/rox/rox-filer-2.11.tar.bz2;
+    url = "mirror://sourceforge/rox/rox-filer-${version}.tar.bz2";
     sha256 = "a929bd32ee18ef7a2ed48b971574574592c42e34ae09f36604bf663d7c101ba8";
   };
 
-  buildInputs = [ pkgconfig perl libxml2 libglade gtk shared_mime_info intltool gettext gcc vim hicolor_icon_theme libSM ];
+  buildInputs = [ pkgconfig libxml2 gtk shared_mime_info hicolor_icon_theme libSM ];
 
   patches = [
     ./rox-filer-2.11-in-source-build.patch
@@ -71,7 +70,7 @@ in stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "Fast, lightweight, gtk2 file manager";
     homepage = "http://rox.sourceforge.net/desktop";
-    license = "GPL-2 LGPL-2";
+    license = with licenses; [ gpl2 lgpl2 ];
     platforms = platforms.linux;
     maintainers = [ maintainers.eleanor ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7ed8ebb6779..167dc799d891 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16423,7 +16423,6 @@ in
 
   rox-filer = callPackage ../desktops/rox/rox-filer {
     gtk = gtk2;
-    inherit (gnome2) libglade;
   };
 
   xfce = xfce4-12;
