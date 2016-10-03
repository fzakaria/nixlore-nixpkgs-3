From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] lxqt: Add libkscreen to systemPackages
Date: Mon, 03 Oct 2016 22:26:23 +0000
Message-ID: <19212.patch.fbe7c92bd519@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/fbe7c92bd519f5ee409e3d4b8481c39f6ea122d4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 4b6100e25e35..aac2de6ff5d1 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -32,8 +32,8 @@ in
 
     environment.systemPackages = [
       pkgs.kde5.kwindowsystem # provides some QT5 plugins needed by lxqt-panel
+      pkgs.kde5.libkscreen # provides plugins for screen management software
       pkgs.kde5.oxygen-icons5 # default icon theme
-      pkgs.qt5.qtsvg # provides QT5 plugins for svg icons
       pkgs.libfm
       pkgs.libfm-extra
       pkgs.lxmenu-data
@@ -62,6 +62,7 @@ in
       pkgs.lxqt.qtermwidget
       pkgs.menu-cache
       pkgs.openbox # default window manager
+      pkgs.qt5.qtsvg # provides QT5 plugins for svg icons
     ];
 
     # Link some extra directories in /run/current-system/software/share
