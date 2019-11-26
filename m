From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/73] fix: theme & icons
Date: Tue, 26 Nov 2019 03:11:28 +0000
Message-ID: <74242.patch.f7737be4e168@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/f7737be4e168101d97c3f065368c148ff52f390d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 27173ffb52d9..6ef76aa17ca4 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -36,10 +36,14 @@ in
 
       # packages
       nemo
+      cinnamon-control-center
+      cinnamon-settings-daemon
 
       # theme
       pkgs.gnome3.adwaita-icon-theme
+      pkgs.hicolor-icon-theme
       pkgs.gnome3.gnome-themes-extra
+      pkgs.gnome3.gtk
     ];
 
     environment.pathsToLink = [
