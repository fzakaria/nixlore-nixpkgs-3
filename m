From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] use kernel package with bcachefs support until it's in mainline
Date: Mon, 08 May 2017 00:37:32 +0000
Message-ID: <25603.patch.977f2ea9a014@nixpkgs.nixlore.dev>
In-Reply-To: <25603@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603/commits/977f2ea9a0140cc1b1275901fe87b2a849dfa72a
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/bcachefs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d5058d8fe5a4..227707173a3d 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -13,6 +13,8 @@ in
 
     system.fsPackages = [ pkgs.bcachefs-tools ];
 
+    # use kernel package with bcachefs support until it's in mainline
+    boot.kernelPackages = pkgs.linuxPackages_testing_bcachefs;
     boot.initrd.availableKernelModules = mkIf inInitrd [ "bcachefs" ];
 
     boot.initrd.extraUtilsCommands = mkIf inInitrd
