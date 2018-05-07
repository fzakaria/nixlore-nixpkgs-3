From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plank: add autoreconfHook
Date: Mon, 07 May 2018 23:44:57 +0000
Message-ID: <40153.patch.2f9fd6ff591f@nixpkgs.nixlore.dev>
In-Reply-To: <40153@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153/commits/2f9fd6ff591ff6d1ef43492b4524ee5894c20c4c
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plank/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/plank/default.nix b/pkgs/applications/misc/plank/default.nix
index 3e69f4a97c11..46e26666b408 100644
--- a/pkgs/applications/misc/plank/default.nix
+++ b/pkgs/applications/misc/plank/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, vala, atk, cairo, glib, gnome3, gtk3, libwnck3
 , libX11, libXfixes, libXi, pango, intltool, pkgconfig, libxml2
 , bamf, gdk_pixbuf, libdbusmenu-gtk3, file
-, wrapGAppsHook, gobjectIntrospection }:
+, wrapGAppsHook, autoreconfHook, gobjectIntrospection }:
 
 stdenv.mkDerivation rec {
   pname = "plank";
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     libxml2 # xmllint
     wrapGAppsHook
     gobjectIntrospection
+    autoreconfHook
   ];
 
   buildInputs = [ vala atk cairo glib gnome3.gnome-menus
