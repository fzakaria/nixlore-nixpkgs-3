From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Revert "Use a start-script"
Date: Mon, 03 Oct 2016 04:10:28 +0000
Message-ID: <19183.patch.844483e5cfd5@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/844483e5cfd546e1f6eab237842ad5d9ba7f917e
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2c2437bd2432537f3b6da3749e35d0cbb130c326.
---
 nixos/modules/services/desktops/dunst.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index 971fe7a8fcef..dc45b261cd0f 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -80,12 +80,6 @@ let
     timeout     = ${toString cfg.urgency.critical.timeout}
 '';
 
-    dunstStartScript = builtins.toFile "dunst-start-script" ''
-      #!/usr/bin/env bash
-
-      ${pkgs.dunst}/bin/dunst -config ${dunstConf}
-    '';
-
 in
 with lib;
 {
@@ -435,7 +429,7 @@ with lib;
             description = "Dunst Daemon";
             wantedBy    = [ "multi-user.target" ];
 
-            serviceConfig.ExecStart = "${dunstStartScript}";
+            serviceConfig.ExecStart = "${pkgs.dunst}/bin/dunst -config ${dunstConf} ";
         };
 
     };
