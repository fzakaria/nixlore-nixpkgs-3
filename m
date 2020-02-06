From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnash: fix build with pangox-compat
Date: Thu, 06 Feb 2020 20:09:40 +0000
Message-ID: <79385.patch.0060742650e5@nixpkgs.nixlore.dev>
In-Reply-To: <79385@nixpkgs.nixlore.dev>
References: <79385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79385/commits/0060742650e5252ddc7b1c9c57026c0d8d5a9f54
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/gnash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/gnash/default.nix b/pkgs/misc/gnash/default.nix
index cfc0c3f7301a..61facc19ce19 100644
--- a/pkgs/misc/gnash/default.nix
+++ b/pkgs/misc/gnash/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchgit, fetchpatch, autoreconfHook
 , pkgconfig, libtool, boost, SDL
-, glib, pango, gettext, curl, xorg
+, glib, pangox_compat, gettext, curl, xorg
 , libpng, libjpeg, giflib, speex, atk
 
 # renderers
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
   buildInputs = [
     glib gettext boost curl SDL speex
     xorg.libXmu xorg.libSM xorg.libXt
-    libpng libjpeg giflib pango atk
+    libpng libjpeg giflib pangox_compat atk
   ] ++ optional  enableAGG       agg
     ++ optional  enableCairo     cairo
     ++ optional  enableQt        qt4
