From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot: tmpOnTmpfs -> tmpfsOnTmp
Date: Fri, 22 Dec 2017 23:45:14 +0000
Message-ID: <32990.patch.5bf420288c50@nixpkgs.nixlore.dev>
In-Reply-To: <32990@nixpkgs.nixlore.dev>
References: <32990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32990/commits/5bf420288c508aaf70e9566609e170552af1b958
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                 | 2 ++
 nixos/modules/system/boot/tmp.nix        | 6 +++---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 5e207a9509e2..aed5367184ab 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -217,5 +217,7 @@ with lib;
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "theme" ] [ "programs" "zsh" "ohMyZsh" "theme" ])
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "custom" ] [ "programs" "zsh" "ohMyZsh" "custom" ])
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "plugins" ] [ "programs" "zsh" "ohMyZsh" "plugins" ])
+
+    (mkRenamedOptionModule [ "boot" "tmpOnTmpfs" ] [ "boot" "tmpfsOnTmp" ])
   ];
 }
diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 5bf5e2eb2ec5..fd89dcac3a8a 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -16,7 +16,7 @@ with lib;
       '';
     };
 
-    boot.tmpOnTmpfs = mkOption {
+    boot.tmpfsOnTmp = mkOption {
       type = types.bool;
       default = false;
       description = ''
@@ -30,10 +30,10 @@ with lib;
 
   config = {
 
-    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
+    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpfsOnTmp "tmp.mount";
 
     systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
 
   };
 
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 26f7945a4eda..3d7108660cb3 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -462,7 +462,7 @@ in
             options = [ "trans=virtio" "version=9p2000.L" "cache=loose" ];
             neededForBoot = true;
           };
-        "/tmp" = mkIf config.boot.tmpOnTmpfs
+        "/tmp" = mkIf config.boot.tmpfsOnTmp
           { device = "tmpfs";
             fsType = "tmpfs";
             neededForBoot = true;
