From: "Ioannis Koutras" <ioannis.koutras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! filezilla: 3.31.0 -> 3.40.0
Date: Tue, 05 Mar 2019 13:59:55 +0000
Message-ID: <56883.patch.ffb1627dc034@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883/commits/ffb1627dc034033ea1abc8c31c558ec8994b350c
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ftp/filezilla/default.nix      | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index 5a11c66dc4d9..58544c5b1c2f 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -1,28 +1,26 @@
-{ stdenv, fetchsvn, autoconf, automake, libtool
-,  dbus, gnutls, wxGTK30, libidn, tinyxml, gettext
-, pkgconfig, xdg_utils, gtk2, sqlite, pugixml, libfilezilla, nettle }:
+{ stdenv, fetchurl, dbus, gnutls, wxGTK30, libidn, tinyxml, gettext
+, pkgconfig, xdg_utils, sqlite, pugixml, libfilezilla }:
 
 stdenv.mkDerivation rec {
   name = "filezilla-${version}";
   version = "3.40.0";
 
-  src = fetchsvn {
-    url = "https://svn.filezilla-project.org/svn/FileZilla3/tags/${version}";
-    sha256 = "0sxik1kjyjbpjkf74yzp9lmi6sxmrqqd3a2y3nz7ampyr1ayv5dz";
+  src = fetchurl {
+    url = "https://download.filezilla-project.org/client/FileZilla_${version}_src.tar.bz2";
+    sha256 = "11b0410fcwrahq5dd7ph10bc09m62sxra4bjp0kj5gph822s0v63";
   };
 
   configureFlags = [
     "--disable-manualupdatecheck"
+    "--disable-autoupdatecheck"
   ];
 
-  nativeBuildInputs = [ autoconf automake libtool pkgconfig ];
+  nativeBuildInputs = [ pkgconfig gettext ];
   buildInputs = [
-    dbus gnutls wxGTK30 libidn tinyxml gettext xdg_utils gtk2 sqlite
-    pugixml libfilezilla nettle ];
+    dbus gnutls wxGTK30 libidn tinyxml xdg_utils wxGTK30.gtk sqlite
+    pugixml libfilezilla ];
 
-  preConfigure = ''
-    autoreconf -i
-    '';
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     homepage = https://filezilla-project.org/;
