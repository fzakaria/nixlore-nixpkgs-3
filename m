From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] mate-session-manager: remove explicitly dependence on gsettings_desktop_schemas
Date: Mon, 25 Dec 2017 01:16:58 +0000
Message-ID: <33039.patch.9dcbdb739f32@nixpkgs.nixlore.dev>
In-Reply-To: <33039@nixpkgs.nixlore.dev>
References: <33039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33039/commits/9dcbdb739f32ec38d51f754400e8362de8d566ec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is propagated by gtk3.
---
 pkgs/desktops/mate/mate-session-manager/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
index 2a70e39801ba..f15a78120cba 100644
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ b/pkgs/desktops/mate/mate-session-manager/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, intltool, xtrans, dbus_glib, systemd,
-  libSM, libXtst, gtk3, gsettings_desktop_schemas, mate-desktop,
-  hicolor_icon_theme, wrapGAppsHook
+  libSM, libXtst, gtk3, mate-desktop, hicolor_icon_theme,
+  wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     libSM
     libXtst
     gtk3
-    gsettings_desktop_schemas
     mate-desktop
     hicolor_icon_theme
   ];
