From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] pantheon.contractor: add wrapGAppsHook
Date: Fri, 22 Mar 2019 04:17:59 +0000
Message-ID: <58106.patch.d04c4ff1c298@nixpkgs.nixlore.dev>
In-Reply-To: <58106@nixpkgs.nixlore.dev>
References: <58106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58106/commits/d04c4ff1c29869e414a89dd2d93aa14e1832fb17
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably got tossed out somehow.
---
 pkgs/desktops/pantheon/services/contractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/contractor/default.nix b/pkgs/desktops/pantheon/services/contractor/default.nix
index a979b1341954..d7d3cdb03125 100644
--- a/pkgs/desktops/pantheon/services/contractor/default.nix
+++ b/pkgs/desktops/pantheon/services/contractor/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pantheon, meson, python3, ninja, pkgconfig, vala, glib, libgee, dbus, glib-networking, gobject-introspection }:
+{ stdenv, fetchFromGitHub, pantheon, meson, python3, ninja, pkgconfig, vala, glib, libgee, dbus, glib-networking, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "contractor";
@@ -19,12 +19,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     dbus
-    gobject-introspection
     meson
     ninja
     pkgconfig
     python3
     vala
+    wrapGAppsHook
   ];
 
   buildInputs = [
