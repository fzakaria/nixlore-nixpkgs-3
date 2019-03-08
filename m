From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpilot-ng: Fix build and cleanup
Date: Fri, 08 Mar 2019 20:51:23 +0000
Message-ID: <57088.patch.511ff19e654a@nixpkgs.nixlore.dev>
In-Reply-To: <57088@nixpkgs.nixlore.dev>
References: <57088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57088/commits/511ff19e654a5748ddd5ecf62b227618afebd8a2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xpilot/default.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/games/xpilot/default.nix b/pkgs/games/xpilot/default.nix
index 86412c0fa768..2ae25e957bb2 100644
--- a/pkgs/games/xpilot/default.nix
+++ b/pkgs/games/xpilot/default.nix
@@ -1,23 +1,20 @@
-{stdenv, fetchurl, libX11, libSM, SDL, libGLU_combined, expat, SDL_ttf, SDL_image, zlib}:
-let
-  buildInputs = [
-    libX11 libSM SDL SDL_ttf SDL_image libGLU_combined expat zlib
-  ];
-in
+{ stdenv, fetchurl, libX11, libSM, SDL, libGLU_combined, expat, SDL_ttf
+, SDL_image, zlib, libXxf86misc }:
 stdenv.mkDerivation rec {
-  version = "4.7.3";
   name = "xpilot-ng-${version}";
-  inherit buildInputs;
+  version = "4.7.3";
   src = fetchurl {
     url = "mirror://sourceforge/xpilot/xpilot_ng/${name}/${name}.tar.gz";
     sha256 = "02a7pnp88kh88fzda5q8mzlckk6y9r5fw47j00h26wbsfly0k1zj";
   };
-  meta = {
-    inherit version;
-    description = ''A multiplayer X11 space combat game'';
+  buildInputs = [
+    libX11 libSM SDL SDL_ttf SDL_image libGLU_combined expat zlib libXxf86misc
+  ];
+  meta = with stdenv.lib; {
+    description = "A multiplayer X11 space combat game";
     homepage = http://xpilot.sf.net/;
-    license = stdenv.lib.licenses.gpl2Plus ;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.raskin ];
+    platforms = platforms.linux;
   };
 }
