From: "Tobias Blaschke" <code@tobiasblaschke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] KMyMoney: fix missing icons
Date: Wed, 26 Aug 2015 12:12:41 +0000
Message-ID: <9455.patch.c310227e94a7@nixpkgs.nixlore.dev>
In-Reply-To: <9455@nixpkgs.nixlore.dev>
References: <9455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9455/commits/c310227e94a7248082adc1ceae6d1638b2d9d144
X-GitHub-Login: milnet2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons were missing in kmymoney during runtime.
---
 pkgs/applications/office/kmymoney/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 87e3bfd53126..8a3ba47c4042 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, cmake, kdelibs, automoc4, kdepimlibs, gettext, pkgconfig
 , shared_mime_info, perl, boost, gpgme, gmpxx, libalkimia, libofx, libical
-, doxygen }:
+, doxygen, oxygen_icons, kactivities }:
 
 stdenv.mkDerivation rec {
   name = "kmymoney-4.6.4";
@@ -11,16 +11,23 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ kdepimlibs perl boost gpgme gmpxx libalkimia libofx libical
-                  doxygen ];
-  nativeBuildInputs = [ cmake automoc4 gettext shared_mime_info pkgconfig ];
+                  doxygen oxygen_icons kactivities shared_mime_info ];
+  nativeBuildInputs = [ cmake automoc4 gettext pkgconfig ]; 
 
   KDEDIRS = libalkimia;
 
+  postInstall = ''
+    ln -s ${shared_mime_info}/share/mime/application/* $out/share/mime/application/
+    ln -s ${shared_mime_info}/share/mime/inode $out/share/mime/inode
+    ln -s ${oxygen_icons}/share/icons/oxygen/ $out/share/icons/oxygen
+  '';
+
   patches = [ ./qgpgme.patch ];
 
   meta = {
     homepage = http://kmymoney2.sourceforge.net/;
     description = "KDE personal money manager";
     inherit (kdelibs.meta) platforms maintainers;
+    priority = 100;
   };
 }
