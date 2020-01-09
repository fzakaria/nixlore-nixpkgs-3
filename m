From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/waybar: restart service
Date: Thu, 09 Jan 2020 20:18:14 +0000
Message-ID: <77392.patch.492f8c2ef489@nixpkgs.nixlore.dev>
In-Reply-To: <77392@nixpkgs.nixlore.dev>
References: <77392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77392/commits/492f8c2ef489f2692db182de9c3e73508ce54ca5
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waybar sometimes fails, especially when sway is being started. This
should circumvent some headaches.
---
 nixos/modules/programs/waybar.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/waybar.nix b/nixos/modules/programs/waybar.nix
index 22530e6c7d4d..1038ca70567f 100644
--- a/nixos/modules/programs/waybar.nix
+++ b/nixos/modules/programs/waybar.nix
@@ -12,7 +12,10 @@ with lib;
       description = "Waybar as systemd service";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
-      script = "${pkgs.waybar}/bin/waybar";
+      serviceConfig = {
+        ExecStart = "${pkgs.waybar}/bin/waybar";
+        Restart = "always";
+      };
     };
   };
 
