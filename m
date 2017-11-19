From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "gdm: don't start getty@tty1 if enabled"
Date: Sun, 19 Nov 2017 11:00:28 +0000
Message-ID: <31820.patch.38a18e5ecd50@nixpkgs.nixlore.dev>
In-Reply-To: <31820@nixpkgs.nixlore.dev>
References: <31820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31820/commits/38a18e5ecd50760adc9d4cce49fe144b347868a4
X-GitHub-Login: pierrechevalier83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit isn't needed anymore since we now run gdm on tty7.

This reverts commit 440178d729efbc279a70c93495b6212db029f180.
---
 nixos/modules/services/x11/display-managers/gdm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index e83f26516f5f..45a67ac040b8 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -125,8 +125,6 @@ in
       "getty@tty1.service"
     ];
 
-    systemd.services."getty@tty1".enable = false;
-    systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];
     systemd.services.display-manager.serviceConfig = {
       # Restart = "always"; - already defined in xserver.nix
       KillMode = "mixed";
