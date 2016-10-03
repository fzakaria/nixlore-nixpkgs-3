From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] dunst service: remove package option
Date: Mon, 03 Oct 2016 04:10:36 +0000
Message-ID: <19183.patch.49d4264743bb@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/49d4264743bb7018276c34184185f2c7306f6b72
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index d2552f72ae7a..e093043c040b 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -431,12 +431,6 @@ with lib;
       description = "Extra configuration to append to the config file.";
     };
 
-    package = mkOption {
-      type = types.package;
-      default = pkgs.dunst;
-      defaultText = "pkgs.dunst";
-      description = "dunst derivation to use.";
-    };
   };
 
 
@@ -450,7 +444,7 @@ with lib;
       serviceConfig = {
         Type = "dbus";
         BusName = "org.freedesktop.Notifications";
-        ExecStart = "${cfg.package}/bin/dunst -config ${dunstConf}";
+        ExecStart = "${pkgs.dunst}/bin/dunst -config ${dunstConf}";
         Restart = "always";
         RestartSec = 3;
       };
