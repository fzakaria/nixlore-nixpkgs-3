From: "aaron levin" <aaron.levin@soundcloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove default scsiLinkPolicy
Date: Wed, 16 Dec 2015 22:35:47 +0000
Message-ID: <11767.patch.c3e010720191@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767/commits/c3e010720191c29df9728a3fb9697bcd237031e1
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/power-management.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index 6086f06ca3d8..fbd7867a0953 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -71,7 +71,6 @@ in
 
     # FIXME: Implement powersave governor for sandy bridge or later Intel CPUs
     powerManagement.cpuFreqGovernor = mkDefault "ondemand";
-    powerManagement.scsiLinkPolicy = mkDefault "max_performance";
 
     systemd.targets.post-resume = {
       description = "Post-Resume Actions";
