From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "miraclecast: init at 0.0-git-20151002"
Date: Sat, 14 Nov 2015 16:26:14 +0000
Message-ID: <11023.patch.c9ead485a87d@nixpkgs.nixlore.dev>
In-Reply-To: <11023@nixpkgs.nixlore.dev>
References: <11023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11023/commits/c9ead485a87d5d23fdddb1f07e75f5c3c3d208b3
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completes the revert of commit 9e33e2365eeff59e9a25701dc2cf8dbcc38a9dc8.

which was started in 741bf840dad05cd1728481045466811ae8ae8281
---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b9480a26491..45025d4b3b99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10168,10 +10168,6 @@ let
 
   mingetty = callPackage ../os-specific/linux/mingetty { };
 
-  miraclecast = callPackage ../os-specific/linux/miraclecast {
-    systemd = systemd.override { enableKDbus = true; };
-  };
-
   mkinitcpio-nfs-utils = callPackage ../os-specific/linux/mkinitcpio-nfs-utils { };
 
   module_init_tools = callPackage ../os-specific/linux/module-init-tools { };
