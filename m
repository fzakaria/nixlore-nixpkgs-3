From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pan: wrap to provide gpg2, which it crashes without
Date: Wed, 21 Mar 2018 13:00:42 +0000
Message-ID: <37561.patch.96f0d4e98cd0@nixpkgs.nixlore.dev>
In-Reply-To: <37561@nixpkgs.nixlore.dev>
References: <37561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37561/commits/96f0d4e98cd0be7c05b4b2d0a3a6d8db2c6726c5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #37556.
---
 pkgs/applications/networking/newsreaders/pan/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/newsreaders/pan/default.nix b/pkgs/applications/networking/newsreaders/pan/default.nix
index 42788cfe1a5b..34e24823e462 100644
--- a/pkgs/applications/networking/newsreaders/pan/default.nix
+++ b/pkgs/applications/networking/newsreaders/pan/default.nix
@@ -1,6 +1,7 @@
 { spellChecking ? true
 , stdenv, fetchurl, pkgconfig, gtk2, gtkspell2 ? null
 , perl, pcre, gmime, gettext, intltool, itstool, libxml2, dbus-glib, libnotify
+, makeWrapper, gnupg
 }:
 
 assert spellChecking -> gtkspell2 != null;
@@ -15,10 +16,14 @@ stdenv.mkDerivation {
     sha256 = "0l07y75z8jxhbmfv28slw81gjncs7i89x7fq44zif7xhq5vy7yli";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ gtk2 perl gmime gettext intltool itstool libxml2 dbus-glib libnotify ]
+  nativeBuildInputs = [ pkgconfig makeWrapper ];
+  buildInputs = [ gtk2 perl gmime gettext gnupg intltool itstool libxml2 dbus-glib libnotify ]
     ++ stdenv.lib.optional spellChecking gtkspell2;
 
+  postInstall = ''
+    wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
+  '';
+
   enableParallelBuilding = true;
 
   meta = {
