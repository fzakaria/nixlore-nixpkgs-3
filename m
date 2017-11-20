From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "gdm: don't start getty@tty1 if enabled"
Date: Mon, 20 Nov 2017 21:50:55 +0000
Message-ID: <31873.patch.0d3101ac4328@nixpkgs.nixlore.dev>
In-Reply-To: <31873@nixpkgs.nixlore.dev>
References: <31873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31873/commits/0d3101ac432855df003934113029339cc41ea1f9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit isn't needed anymore since we now run gdm on tty7.

This reverts commit 440178d729efbc279a70c93495b6212db029f180.

(cherry picked from commit aed114ecb92b3cb79e68ec2792a42d04be052c91)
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
