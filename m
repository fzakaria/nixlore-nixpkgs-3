From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] lxqt: Add qtsvg to systemPackages
Date: Mon, 03 Oct 2016 22:26:21 +0000
Message-ID: <19212.patch.0b4e3e7822a2@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/0b4e3e7822a2a429e752e94dd917c48a3d780139
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 4a89ee880ca2..4b6100e25e35 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -33,6 +33,7 @@ in
     environment.systemPackages = [
       pkgs.kde5.kwindowsystem # provides some QT5 plugins needed by lxqt-panel
       pkgs.kde5.oxygen-icons5 # default icon theme
+      pkgs.qt5.qtsvg # provides QT5 plugins for svg icons
       pkgs.libfm
       pkgs.libfm-extra
       pkgs.lxmenu-data
@@ -65,8 +66,9 @@ in
 
     # Link some extra directories in /run/current-system/software/share
     environment.pathsToLink = [
-      "/share/lxqt"
       "/share/desktop-directories"
+      "/share/icons"
+      "/share/lxqt"
     ];
 
   };
