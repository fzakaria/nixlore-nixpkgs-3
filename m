From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Wed, 04 Aug 2021 18:06:46 +0000
Message-ID: <46541.c892863340@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-892863340
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I meant, yes. LVM2 manages device mapper things for you. We currently only support booting from thin pools or lvmthin(7), but not lvmcache(7).

Can you try if this works:
```diff
diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 98a0e2ddef9..a4311c6baa9 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -48,11 +48,13 @@ in {
         extraUtilsCommands = ''
           copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/pdata_tools
           copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/thin_check
+          copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/cache_check
         '';
       };
 
       environment.etc."lvm/lvm.conf".text = ''
         global/thin_check_executable = "${pkgs.thin-provisioning-tools}/bin/thin_check"
+        global/cache_check_executable = "${pkgs.thin-provisioning-tools}/bin/cache_check"
       '';
     })
     (mkIf (cfg.dmeventd.enable || cfg.boot.thin.enable) {
@@ -61,6 +63,7 @@ in {
           cat << EOF >> /etc/lvm/lvm.conf
           ${optionalString cfg.boot.thin.enable ''
             global/thin_check_executable = "$(command -v thin_check)"
+            global/cache_check_executable = "$(command -v cache_check)"
           ''}
           ${optionalString cfg.dmeventd.enable ''
             dmeventd/executable = "$(command -v false)"
```
