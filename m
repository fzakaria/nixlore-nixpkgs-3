From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/74] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Thu, 31 Dec 2026 04:00:16 +0000
Message-ID: <609704.patch.3d3110850414@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/3d31108504140de8af22fc1e7822b576098f592d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the system tray icon not displaying properly when starting steam
from rofi, whose wrapper sets `GDK_PIXBUF_MODULE_FILE`.
---
 pkgs/by-name/st/steam/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 9f196cdd9191..91836e5f1e03 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -93,6 +93,10 @@ let
           # prevents log spam from SteamRT GTK trying to load host GIO modules
           unset GIO_EXTRA_MODULES
 
+          # prevents this variable from leaking from wrapper environments,
+          # which causes the system tray icon not to render properly
+          unset GDK_PIXBUF_MODULE_FILE
+
           # udev event notifications don't work reliably inside containers.
           # SDL2 already tries to automatically detect flatpak and pressure-vessel
           # and falls back to inotify-based discovery [1]. We make SDL2 do the
