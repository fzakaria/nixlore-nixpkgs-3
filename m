From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/upower: drop resumeCommands hack
Date: Tue, 03 Sep 2019 23:33:02 +0000
Message-ID: <68037.patch.16083defb5af@nixpkgs.nixlore.dev>
In-Reply-To: <68037@nixpkgs.nixlore.dev>
References: <68037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68037/commits/16083defb5aff18f70e938c6ecad1c9b11c3054a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced 7 years ago, it's likely the issue has
been fixed. Even possible this could cause issues
with recent upower.
---
 nixos/modules/services/hardware/upower.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index f6ce1101d548..5e7ac7a6e659 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -54,15 +54,6 @@ in
 
     systemd.packages = [ cfg.package ];
 
-    # The upower daemon seems to get stuck after doing a suspend
-    # (i.e. subsequent suspend requests will say "Sleep has already
-    # been requested and is pending").  So as a workaround, restart
-    # the daemon.
-    powerManagement.resumeCommands =
-      ''
-        ${config.systemd.package}/bin/systemctl try-restart upower
-      '';
-
   };
 
 }
