From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i18n: Fix vconsole colorscheme generation
Date: Sun, 17 Jan 2016 17:02:12 +0000
Message-ID: <12442.patch.a86aa5ba383a@nixpkgs.nixlore.dev>
In-Reply-To: <12442@nixpkgs.nixlore.dev>
References: <12442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12442/commits/a86aa5ba383a91e6ceaa1153534f3ae666460361
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/kbd.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/kbd.nix b/nixos/modules/tasks/kbd.nix
index e36e9f85f1e3..f876fe9b3b4f 100644
--- a/nixos/modules/tasks/kbd.nix
+++ b/nixos/modules/tasks/kbd.nix
@@ -4,14 +4,14 @@ with lib;
 
 let
 
-  makeColor = n: value: "COLOR_${toString n}=${value}";
-
-  vconsoleConf = pkgs.writeText "vconsole.conf"
-    ''
-      KEYMAP=${config.i18n.consoleKeyMap}
-      FONT=${config.i18n.consoleFont}
-    '' + concatImapStringsSep "\n" makeColor config.i18n.consoleColors;
-
+  makeColor = n: value: "COLOR_${toString n}=${value}";  
+  colors = concatImapStringsSep "\n" makeColor config.i18n.consoleColors;
+
+  vconsoleConf = pkgs.writeText "vconsole.conf" ''
+    KEYMAP=${config.i18n.consoleKeyMap}
+    FONT=${config.i18n.consoleFont}
+    ${colors}
+  '';
 in
 
 {
