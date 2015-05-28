From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] wesnoth: 1.10.7 -> 1.12.4
Date: Thu, 28 May 2015 18:02:25 +0000
Message-ID: <8043.patch.f54020d9c6a9@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/f54020d9c6a9202ad673ca7a616ffd1eeaa63551
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d7843784880c3d75b9d858528282b450dbd2184)
---
 pkgs/games/wesnoth/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index bcd3f3a453a7..31220b4aa627 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -1,21 +1,23 @@
 { stdenv, fetchurl, cmake, SDL, SDL_image, SDL_mixer, SDL_net, SDL_ttf, pango
 , gettext, zlib, boost, freetype, libpng, pkgconfig, lua, dbus, fontconfig, libtool
-, fribidi, asciidoc }:
+, fribidi, asciidoc, libpthreadstubs, libXdmcp, libxshmfence, libvorbis }:
 
 stdenv.mkDerivation rec {
   pname = "wesnoth";
-  version = "1.10.7";
+  version = "1.12.4";
 
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/sourceforge/${pname}/${name}.tar.bz2";
-    sha256 = "0gi5fzij48hmhhqxc370jxvxig5q3d70jiz56rjn8yx514s5lfwa";
+    sha256 = "19qyylylaljhk45lk2ja0xp7cx9iy4hx07l65zkg20a2v9h50lmz";
   };
 
+  nativeBuildInputs = [ cmake pkgconfig ];
+
   buildInputs = [ SDL SDL_image SDL_mixer SDL_net SDL_ttf pango gettext zlib
-                  boost fribidi cmake freetype libpng pkgconfig lua
-                  dbus fontconfig libtool ];
+                  boost fribidi freetype libpng lua libpthreadstubs libXdmcp
+                  dbus fontconfig libtool libxshmfence libvorbis ];
 
   cmakeFlags = [ "-DENABLE_STRICT_COMPILATION=FALSE" ]; # newer gcc problems http://gna.org/bugs/?21030
 
