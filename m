From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] gnome-weather: add missing dependency
Date: Tue, 29 Mar 2016 08:34:01 +0000
Message-ID: <14290.patch.5432d10616fa@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/5432d10616fab3a22a05f11d0091e641fa53581b
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/apps/gnome-weather/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/default.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/default.nix
index f4d2c8ad0c19..599bed87d6ee 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, pkgconfig, gnome3, gtk3, wrapGAppsHook, gjs
-, libgweather, intltool, itstool }:
+, libgweather, intltool, itstool, geoclue2 }:
 
 stdenv.mkDerivation rec {
   inherit (import ./src.nix fetchurl) name src;
 
   buildInputs = [
     pkgconfig gtk3 wrapGAppsHook gjs intltool itstool
-    libgweather gnome3.defaultIconTheme
+    libgweather gnome3.defaultIconTheme geoclue2
   ];
 
   meta = with stdenv.lib; {
