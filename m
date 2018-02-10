From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/55] vms module: overlay writable nix store on VM
Date: Sat, 10 Feb 2018 22:15:26 +0000
Message-ID: <34823.patch.7c11b94ac169@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/7c11b94ac1697fe49d53001930fc59e780df1c18
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index f4a51caaec29..54b3bed60351 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -164,7 +164,7 @@ let
 
     boot.initrd.kernelModules = [
       "virtio" "virtio_pci" "virtio_net" "virtio_rng" "virtio_blk"
-      "virtio_console" "9p" "9pnet" "9pnet_virtio"
+      "virtio_console" "9p" "9pnet" "9pnet_virtio" "overlay"
     ];
     boot.initrd.extraUtilsCommands =
       ''
@@ -186,16 +186,22 @@ let
         touch $targetRoot/etc/NIXOS
 
         mkdir -p $targetRoot/boot
+
+        # Mount writable store
+        mkdir -p $targetRoot/nix/.rw-store/store $targetRoot/nix/.rw-store/work $targetRoot/nix/store
+        mount -t overlay overlay $targetRoot/nix/store \
+          -o lowerdir=$targetRoot/nix/.ro-store,upperdir=$targetRoot/nix/.rw-store/store,workdir=$targetRoot/nix/.rw-store/work || fail
       '';
 
     fileSystems = {
       "/".device = "/dev/vda";
-      "/nix/store" = {
+      "/nix/.ro-store" = {
         device = "store";
         fsType = "9p";
         # TODO: optimize the size given in msize by highly evolved trial-and-failure (and just below, too)
         # Warning: cache=loose works only because this mount is read-only.
         options = [ "trans=virtio" "version=9p2000.L" "cache=loose" "msize=262144" ];
+        neededForBoot = true;
       };
     } // listToAttrs (imap (i: n: nameValuePair n {
       device = "shared${toString i}";
@@ -240,7 +246,8 @@ let
         # Boot
         ''-kernel ${toplevel}/kernel''
         ''-initrd ${toplevel}/initrd''
-        ''-append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0"''
+        ''-append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0 boot.shell_on_fail"''
+        # TODO: remove boot.shell_on_fail
       ] ++ # Shared and persisted filesystems
       imap (i: n:
         ''-virtfs local,path="${mcfg.shared.${n}}",security_model=mapped-xattr,mount_tag="shared${toString i}"''
