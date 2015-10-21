From: "Simon Vandel Sillesen" <simon.vandel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tvheadend: 4.0.4 -> 4.0.6
Date: Wed, 21 Oct 2015 07:15:53 +0000
Message-ID: <10505.patch.d495ac2957ea@nixpkgs.nixlore.dev>
In-Reply-To: <10505@nixpkgs.nixlore.dev>
References: <10505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10505/commits/d495ac2957ea63dfc4dd8d5e14753ee1d9ffbebd
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a comment about network download, and cleaned it up a little
---
 pkgs/servers/tvheadend/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index c7b4e5153176..79bade94569f 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -1,19 +1,25 @@
 {avahi, dbus, fetchurl, git, gzip, libav, libiconv, openssl, pkgconfig, python
 , stdenv, which, zlib}:
 
-let version = "4.0.4";
-    pkgName = "tvheadend"; in
+with stdenv.lib;
+
+let version = "4.0.6";
+    pkgName = "tvheadend";
+
+in
 
 stdenv.mkDerivation rec {
   name = "${pkgName}-${version}";
 
   src = fetchurl {
     url = "https://github.com/tvheadend/tvheadend/archive/v${version}.tar.gz";
-    sha256 = "acc5c852bccb32d6a281f523e78a1cceb4d41987fe015aba3f66e1898b02c168";
+    sha256 = "05jidg7jma3mban40iy1bg3sirw6crscxkd8b70if4kjlf86i31l";
   };
 
   enableParallelBuilding = true;
 
+  # disable dvbscan, as having it enabled causes a network download which
+  # cannot happen during build.
   configureFlags = [ "--disable-dvbscan" ];
 
   buildInputs = [ avahi dbus git gzip libav libiconv openssl pkgconfig python
@@ -28,8 +34,8 @@ stdenv.mkDerivation rec {
         supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
 	Tvheadend offers the HTTP (VLC, MPlayer), HTSP (Kodi, Movian) and SAT>IP streaming.'';
     homepage = "https://tvheadend.org";
-    license = stdenv.lib.licenses.gpl3;
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.simonvandel ];
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.simonvandel ];
   };
 }
