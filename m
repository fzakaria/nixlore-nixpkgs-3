From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dino: fix rendering of logo in about window
Date: Wed, 29 Jan 2020 23:45:57 +0000
Message-ID: <78789.patch.091b710c3f4f@nixpkgs.nixlore.dev>
In-Reply-To: <78789@nixpkgs.nixlore.dev>
References: <78789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78789/commits/091b710c3f4f5138afcec281f1a21a203366820c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously:

** (dino:7442): CRITICAL **: 00:35:22.373: file /build/source/main/src/ui/unified_window.vala: line 86: uncaught error: Unrecognized image file format (gdk-pixbuf-error-quark, 3)

(dino:7442): Gtk-WARNING **: 00:35:22.601: Found an icon but could not load it. Most likely gdk-pixbuf does not provide SVG support.
---
 .../networking/instant-messengers/dino/default.nix             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 7167ad725585..8928814e9670 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -3,7 +3,7 @@
 , gobject-introspection, gnome3, glib, gdk-pixbuf, gtk3, glib-networking
 , xorg, libXdmcp, libxkbcommon
 , libnotify, libsoup, libgee, utillinux, libselinux, libsepol, libpsl, brotli
-, libsignal-protocol-c
+, librsvg, libsignal-protocol-c
 , libgcrypt
 , epoxy
 , at-spi2-core
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
     libpsl
     brotli
     libsignal-protocol-c
+    librsvg
   ];
 
   meta = with stdenv.lib; {
