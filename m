From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] midori: fix file chooser dialog (Ctrl+o)
Date: Thu, 26 Dec 2013 12:30:47 +0000
Message-ID: <1412.patch.550bbc291b25@nixpkgs.nixlore.dev>
In-Reply-To: <1412@nixpkgs.nixlore.dev>
References: <1412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1412/commits/550bbc291b25ccabff3b689556f578b7cc02931f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/midori/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/midori/default.nix b/pkgs/applications/networking/browsers/midori/default.nix
index e8d0f4f5baae..314b368516d0 100644
--- a/pkgs/applications/networking/browsers/midori/default.nix
+++ b/pkgs/applications/networking/browsers/midori/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, cmake, pkgconfig, intltool, vala, makeWrapper
-, webkitgtk, librsvg, libnotify
+, gtk3, webkitgtk, librsvg, libnotify
 , glib_networking, gsettings_desktop_schemas
 }:
 
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     wrapProgram $out/bin/midori \
       --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules" \
-      --prefix XDG_DATA_DIRS : "${gsettings_desktop_schemas}/share"
+      --set XDG_DATA_DIRS "${gtk3}/share:${gsettings_desktop_schemas}/share"
   '';
 }
