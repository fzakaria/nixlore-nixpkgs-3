From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/83] filezilla: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:09 +0000
Message-ID: <38858.patch.52c9c75e6521@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/52c9c75e6521a36921fa505d315ff1b68dc52195
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ftp/filezilla/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index 49ac1d26dda6..2bb387c85d93 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchurl, dbus, gnutls, wxGTK30, libidn, tinyxml, gettext
-, pkgconfig, xdg_utils, gtk2, sqlite, pugixml, libfilezilla, nettle }:
+{ stdenv, fetchurl, dbus, gnutls, wxGTK_3, libidn, tinyxml, gettext
+, pkgconfig, xdg_utils, sqlite, pugixml, libfilezilla, nettle }:
 
-let version = "3.31.0"; in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "filezilla-${version}";
+  version = "3.31.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/filezilla/FileZilla_Client/${version}/FileZilla_${version}_src.tar.bz2";
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
-    dbus gnutls wxGTK30 libidn tinyxml gettext xdg_utils gtk2 sqlite
+    dbus gnutls wxGTK_3 wxGTK_3.gtk libidn tinyxml gettext xdg_utils sqlite
     pugixml libfilezilla nettle ];
 
   meta = with stdenv.lib; {
