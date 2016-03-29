From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] gnome-online-accounts: fix by removing autoreconf
Date: Tue, 29 Mar 2016 08:33:51 +0000
Message-ID: <14290.patch.b602d29a5bcd@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/b602d29a5bcdfb90da9fb43bb9c4d0c1b8c79160
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the original goal of this autoreconf stuff, but it now
breaks the build.
---
 .../gnome-3/3.20/core/gnome-online-accounts/default.nix  | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/default.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/default.nix
index d810fbb862b7..703d55e42d01 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, glib, libxslt, gtk, makeWrapper
 , webkitgtk, json_glib, rest, libsecret, dbus_glib, gnome_common
-, telepathy_glib, intltool, dbus_libs, icu, autoreconfHook
+, telepathy_glib, intltool, dbus_libs, icu
 , libsoup, docbook_xsl_ns, docbook_xsl, gnome3
 }:
 
@@ -11,13 +11,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  preAutoreconf = ''
-    sed '/disable-settings/d' -i configure.ac
-    sed "/if HAVE_INTROSPECTION/a INTROSPECTION_COMPILER_ARGS = --shared-library=$out/lib/libgoa-1.0.so" -i src/goa/Makefile.am
-  '';
-
   buildInputs = [ pkgconfig glib libxslt gtk webkitgtk json_glib rest gnome_common makeWrapper
-                  libsecret dbus_glib telepathy_glib intltool icu libsoup autoreconfHook
+                  libsecret dbus_glib telepathy_glib intltool icu libsoup
                   docbook_xsl_ns docbook_xsl gnome3.defaultIconTheme ];
 
   preFixup = ''
