From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Variables instead of string building
Date: Mon, 03 Oct 2016 04:10:26 +0000
Message-ID: <19183.patch.974230aae249@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/974230aae2492cc1a702cfa7801cb81ed4d3dad3
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index 9046f4db5928..dc45b261cd0f 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -6,6 +6,21 @@ let
     cfg = config.services.dunst;
     mkBoolStr = b: if b then "yes" else "false";
 
+    dmenuConfig = if cfg.global.dmenu != null then
+          '' dmenu = ${cfg.global.dmenu}''
+      else
+          "";
+
+    browserConfig = if cfg.global.browser != null then
+          '' browser = ${cfg.global.browser}''
+      else
+          "";
+
+    iconFoldersConfig = if cfg.global.iconFolders != null then
+          '' icon_folders = ${cfg.global.iconFolders}''
+      else
+          "";
+
     dunstConf = builtins.toFile "dunstrc" ''
 [global]
     font                = ${cfg.global.font}
@@ -33,26 +48,11 @@ let
     horizontal_padding  = ${toString cfg.global.horizontalPadding}
     separator_color     = ${cfg.global.separatorColor}
     startup_notification= ${mkBoolStr cfg.global.startupNotification}
-'' +
-    (if cfg.global.dmenu != null then
-        '' dmenu = ${cfg.global.dmenu}''
-    else
-        ""
-    ) +
-    (if cfg.global.browser != null then
-        '' browser = ${cfg.global.browser}''
-    else
-        ""
-    ) +
-''
     icon_position       = ${cfg.global.iconPosition}
-'' +
-    (if cfg.global.iconFolders != null then
-        '' icon_folders = ${cfg.global.iconFolders}''
-    else
-        ""
-    ) +
-''
+
+    ${dmenuConfig}
+    ${browserConfig}
+    ${iconFoldersConfig}
 
 [frame]
     width = ${toString cfg.frame.width}
