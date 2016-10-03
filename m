From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Use a start-script
Date: Mon, 03 Oct 2016 04:10:27 +0000
Message-ID: <19183.patch.f58122aa8415@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/f58122aa84151709d46d89b4846ed67036a3152d
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index dc45b261cd0f..971fe7a8fcef 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -80,6 +80,12 @@ let
     timeout     = ${toString cfg.urgency.critical.timeout}
 '';
 
+    dunstStartScript = builtins.toFile "dunst-start-script" ''
+      #!/usr/bin/env bash
+
+      ${pkgs.dunst}/bin/dunst -config ${dunstConf}
+    '';
+
 in
 with lib;
 {
@@ -429,7 +435,7 @@ with lib;
             description = "Dunst Daemon";
             wantedBy    = [ "multi-user.target" ];
 
-            serviceConfig.ExecStart = "${pkgs.dunst}/bin/dunst -config ${dunstConf} ";
+            serviceConfig.ExecStart = "${dunstStartScript}";
         };
 
     };
