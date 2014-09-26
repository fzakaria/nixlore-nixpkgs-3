From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fixed line length and added longDescription
Date: Fri, 26 Sep 2014 15:25:59 +0000
Message-ID: <4283.patch.88dec0823fef@nixpkgs.nixlore.dev>
In-Reply-To: <4283@nixpkgs.nixlore.dev>
References: <4283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4283/commits/88dec0823fef3b97ae775a233fe4e803e5292ecb
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/freewheeling/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/freewheeling/default.nix b/pkgs/applications/audio/freewheeling/default.nix
index 8be639b762be..32058aeef133 100644
--- a/pkgs/applications/audio/freewheeling/default.nix
+++ b/pkgs/applications/audio/freewheeling/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchsvn, pkgconfig, autoconf, automake, gnutls, freetype, SDL, SDL_gfx, SDL_ttf, liblo, libxml2, alsaLib, jack2, libvorbis, libsndfile, libogg }:
+{ stdenv, fetchsvn, pkgconfig, autoconf, automake, gnutls, freetype,
+SDL, SDL_gfx, SDL_ttf, liblo, libxml2, alsaLib, jack2, libvorbis,
+libsndfile, libogg }:
 
 stdenv.mkDerivation {
   name = "freewheeling-100";
@@ -19,7 +21,18 @@ stdenv.mkDerivation {
   
   meta = {
     description = "A live looping instrument with jack and MIDI support";
-    longDescription = "";
+    longDescription = ''
+        Freewheeling allows us to build repetitive grooves
+        by sampling and directing loops from within spirited improvisation.
+
+        It works because, down to the core, it's built around
+        improv. We leave mice and menus, and dive into our own process
+        of making sound.
+
+        Freewheeling runs under Mac OS X and Linux, and is open source
+        software, released under the GNU GPL license.
+    '' ;
+
     version = "r100";
     homepage = "http://freewheeling.sourceforge.net";
     license = stdenv.lib.licenses.gpl2;
