From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/none: remove
Date: Wed, 01 Apr 2020 21:16:03 +0000
Message-ID: <84037.patch.af6d2c822c51@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037/commits/af6d2c822c5100965d90754fab29fa45c4ff6df5
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This windowManager and desktopManager doesn't even have
an option to use it. git history suggests to me that there's no way anyone
finds this useful anymore.
---
 nixos/modules/module-list.nix                        |  1 -
 .../services/x11/desktop-managers/default.nix        |  2 +-
 nixos/modules/services/x11/desktop-managers/none.nix |  7 -------
 .../modules/services/x11/window-managers/default.nix |  2 +-
 nixos/modules/services/x11/window-managers/none.nix  | 12 ------------
 5 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 nixos/modules/services/x11/desktop-managers/none.nix
 delete mode 100644 nixos/modules/services/x11/window-managers/none.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59355aa666fc..8cb11e8cd6a2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -906,7 +906,6 @@
   ./services/x11/window-managers/icewm.nix
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
-  ./services/x11/window-managers/none.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index ea6aac9f6c92..981ab26cf02c 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -18,7 +18,7 @@ in
   # determines the default: later modules (if enabled) are preferred.
   # E.g., if Plasma 5 is enabled, it supersedes xterm.
   imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./plasma5.nix ./lumina.nix
+    ./xterm.nix ./xfce.nix ./plasma5.nix ./lumina.nix
     ./lxqt.nix ./enlightenment.nix ./gnome3.nix ./kodi.nix ./maxx.nix
     ./mate.nix ./pantheon.nix ./surf-display.nix ./cde.nix
   ];
diff --git a/nixos/modules/services/x11/desktop-managers/none.nix b/nixos/modules/services/x11/desktop-managers/none.nix
deleted file mode 100644
index af7a376ae029..000000000000
--- a/nixos/modules/services/x11/desktop-managers/none.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  services.xserver.desktopManager.session =
-    [ { name = "none";
-        start = "";
-      }
-    ];
-}
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 04a9fc46628c..b32dca52a735 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -35,7 +35,7 @@ in
     ./wmii.nix
     ./xmonad.nix
     ./qtile.nix
-    ./none.nix ];
+  ];
 
   options = {
 
diff --git a/nixos/modules/services/x11/window-managers/none.nix b/nixos/modules/services/x11/window-managers/none.nix
deleted file mode 100644
index 84cf1d770776..000000000000
--- a/nixos/modules/services/x11/window-managers/none.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  services = {
-    xserver = {
-      windowManager = {
-        session = [{
-          name = "none";
-          start = "";
-        }];
-      };
-    };
-  };
-}
