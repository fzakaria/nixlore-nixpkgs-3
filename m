From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caribou: fix build
Date: Mon, 21 Aug 2017 22:44:55 +0000
Message-ID: <28453.patch.f6e0ab759fc7@nixpkgs.nixlore.dev>
In-Reply-To: <28453@nixpkgs.nixlore.dev>
References: <28453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28453/commits/f6e0ab759fc7e7b16b4f9970adb27353c1432d40
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.22/core/caribou/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/core/caribou/default.nix b/pkgs/desktops/gnome-3/3.22/core/caribou/default.nix
index d63b6e86af3b..3f2831a69850 100644
--- a/pkgs/desktops/gnome-3/3.22/core/caribou/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/caribou/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, pkgconfig, gnome3, clutter, dbus, pythonPackages, libxml2, autoconf
+{ fetchurl, stdenv, autoreconfHook, pkgconfig, gnome3, clutter, dbus, pythonPackages, libxml2, autoconf
 , libxklavier, libXtst, gtk2, intltool, libxslt, at_spi2_core, automake }:
 
 let
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     [ glib pkgconfig gtk clutter at_spi2_core dbus pythonPackages.python automake
       pythonPackages.pygobject3 libxml2 libXtst gtk2 intltool libxslt autoconf ];
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   propagatedBuildInputs = [ gnome3.libgee libxklavier ];
 
   preBuild = ''
