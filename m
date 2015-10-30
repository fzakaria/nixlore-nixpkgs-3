From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos/kde5: ready for plasma-5.4
Date: Fri, 30 Oct 2015 21:46:30 +0000
Message-ID: <10731.patch.b102fa5a07f0@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b102fa5a07f0121a0a51455ffd045fac6e505e92
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kde5.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index 5061d59b7c7f..b0528d185e2c 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -37,9 +37,9 @@ let
 
   kf5 = pkgs.kf5_stable;
 
-  plasma5 = pkgs.plasma5_stable.override { inherit kf5; };
+  plasma5 = pkgs.plasma5_stable;
 
-  kdeApps = pkgs.kdeApps_stable.override { inherit kf5; };
+  kdeApps = pkgs.kdeApps_stable;
 
 in
 
@@ -93,13 +93,8 @@ in
       ++ [
         pkgs.qt4 # qtconfig is the only way to set Qt 4 theme
 
-        kdeApps.kde-baseapps
-        kdeApps.kde-base-artwork
-        kdeApps.kmix
+        kdeApps.dolphin
         kdeApps.konsole
-        kdeApps.oxygen-icons
-
-        kdeApps.kde-runtime
 
         pkgs.hicolor_icon_theme
 
