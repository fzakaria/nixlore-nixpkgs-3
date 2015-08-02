From: =?utf-8?q?=C5=81ukasz_Margiela?= <me@xaxes.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added dependency to gnome-music. Can't start without gnome3.tracker
Date: Sun, 02 Aug 2015 12:24:45 +0000
Message-ID: <9087.patch.a2d681b43def@nixpkgs.nixlore.dev>
In-Reply-To: <9087@nixpkgs.nixlore.dev>
References: <9087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9087/commits/a2d681b43defdff5798c61db99537ad09045c94f
X-GitHub-Login: l-margiela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix b/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
index 0193f00da4f5..eb1991d6d61d 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
                   gst_all_1.gstreamer gst_all_1.gst-plugins-base
                   gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad
                   hicolor_icon_theme gnome3.adwaita-icon-theme wrapGAppsHook
-                  gnome3.gsettings_desktop_schemas makeWrapper tracker ];
+                  gnome3.gsettings_desktop_schemas makeWrapper tracker gnome3.tracker ];
 
   wrapPrefixVariables = [ "PYTHONPATH" ];
 
