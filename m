From: "Sergey Mironov" <ierton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gvfs: allow gvfs-network to access it's gconf schemas
Date: Wed, 03 Apr 2013 14:49:13 +0000
Message-ID: <441.patch.b4fdd210a691@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441/commits/b4fdd210a69180fd8209f39703c2e20804a05602
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gvfs-network fails to start until it stores some setting in Gconf (memory
backend is used by default). Unfortunately, it needs schemas for to work
correctly. By default, glib searches for schemas in /usr/share/glib-2.0/schemas
OR under GSETTINGS_SCHEMA_DIR. This patch sets this variable to let gvfs
find it's precious.
---
 pkgs/development/libraries/gvfs/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
index 3940e90c310e..067d3dc93834 100644
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -2,7 +2,7 @@
 , glib, dbus, udev, udisks2, libgcrypt
 , libgphoto2, avahi, libarchive, fuse, libcdio
 , libxml2, libxslt, docbook_xsl
-, lightWeight ? true, gnome, samba }:
+, lightWeight ? true, gnome, samba, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "gvfs-1.14.2";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig intltool libtool ];
 
   buildInputs =
-    [ glib dbus.libs udev udisks2 libgcrypt
+    [ makeWrapper glib dbus.libs udev udisks2 libgcrypt
       libgphoto2 avahi libarchive fuse libcdio
       libxml2 libxslt docbook_xsl
       # ToDo: a ligther version of libsoup to have FTP/HTTP support?
@@ -26,6 +26,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # ToDo: one probably should specify schemas for samba and others here
+  fixupPhase = ''
+    wrapProgram $out/libexec/gvfsd --set GSETTINGS_SCHEMA_DIR "$out/share/glib-2.0/schemas"
+  '';
+
   meta = {
     description = "Virtual Filesystem support library" + stdenv.lib.optionalString lightWeight " (light-weight)";
     platforms = stdenv.lib.platforms.linux;
