From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] doc: correct and format nix code blocks
Date: Wed, 23 Dec 2026 14:35:17 +0000
Message-ID: <606441.patch.8f0b00ff930f@nixpkgs.nixlore.dev>
In-Reply-To: <606441@nixpkgs.nixlore.dev>
References: <606441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606441/commits/8f0b00ff930f90dc97c08d564ec15c08677f653d
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/tcl.section.md       |  7 ++-
 .../manual/installation/installing.chapter.md |  2 +-
 nixos/modules/security/tpm2.md                | 14 ++++--
 nixos/modules/services/backup/borgbackup.md   | 11 +++--
 nixos/modules/services/hardware/trezord.md    |  4 +-
 nixos/modules/services/networking/dsnet.md    | 24 +++++-----
 .../cluster/k3s/docs/CLUSTER_UPKEEP.md        | 14 ++++--
 .../cluster/k3s/docs/examples/INTEL.md        |  4 +-
 .../cluster/k3s/docs/examples/NVIDIA.md       | 48 ++++++++++---------
 .../cluster/k3s/docs/examples/STORAGE.md      | 28 ++++++-----
 10 files changed, 97 insertions(+), 59 deletions(-)

diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
index 49dbf0ccde73..cec5f77ce24b 100644
--- a/doc/languages-frameworks/tcl.section.md
+++ b/doc/languages-frameworks/tcl.section.md
@@ -20,7 +20,12 @@ If you are using `mkTclDerivation`, `--enable-stubs` will be automatically added
 Here is a simple package example to be called with `tclPackages.callPackage`.
 
 ```nix
-{ lib, fetchzip, mkTclDerivation, openssl }:
+{
+  lib,
+  fetchzip,
+  mkTclDerivation,
+  openssl,
+}:
 
 mkTclDerivation (finalAttrs: {
   pname = "tcltls";
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 8ae6c5739cf1..d5c6fd00e8d0 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -497,7 +497,7 @@ reboot
     ./hardware-configuration.nix
   ];
 
-  boot.loader.grub.device = "/dev/sda";   # (for BIOS systems only)
+  boot.loader.grub.device = "/dev/sda"; # (for BIOS systems only)
   boot.loader.systemd-boot.enable = true; # (for UEFI systems only)
 
   # Note: setting fileSystems is generally not
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index 99b487d3bf50..08f19362ca4e 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -83,24 +83,28 @@ They include:
 A typical configuration is:
 
 ```nix
-security.tpm2 = {
+{
+  security.tpm2 = {
     enable = true;
     pkcs11.enable = true;
 
     tctiEnvironment.enable = true;
+  };
 }
 ```
 
 Or to use the `tpm2-abrmd` resource manager:
 
 ```nix
-security.tpm2 = {
+{
+  security.tpm2 = {
     enable = true;
     abrmd.enable = true;
     pkcs11.enable = true;
 
     tctiEnvironment.enable = true;
     tctiEnvironment.interface = "tabrmd";
+  };
 }
 ```
 
@@ -121,9 +125,11 @@ The `tss2` command line utility in `tpm2-tools` will use this file by default.
 If you wish to customize it, you can do so like this:
 
 ```nix
-security.tpm2.fapi = {
+{
+  security.tpm2.fapi = {
     profileName = "P_RSA2048SHA256";
-};
+  };
+}
 ```
 
 This example changes the cryptographic profile from the default P_ECCP256SHA256 to P_RSA2048SHA256.
diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 4edd6f2dc2ee..b64e7d793cb3 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -144,13 +144,18 @@ To backup your home directory to borgbase you have to:
       services.borgbackup.jobs = {
         my_Remote_Backup = {
           paths = [ "/" ];
-          exclude = [ "/nix" "'**/.cache'" ];
-          repo =  "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
+          exclude = [
+            "/nix"
+            "'**/.cache'"
+          ];
+          repo = "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
           encryption = {
             mode = "repokey-blake2";
             passCommand = "cat /run/keys/borgbackup_passphrase";
           };
-          environment = { BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase"; };
+          environment = {
+            BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase";
+          };
           compression = "auto,lzma";
           startAt = "daily";
         };
diff --git a/nixos/modules/services/hardware/trezord.md b/nixos/modules/services/hardware/trezord.md
index 2d461ba25a91..4e711158ed4a 100644
--- a/nixos/modules/services/hardware/trezord.md
+++ b/nixos/modules/services/hardware/trezord.md
@@ -11,7 +11,9 @@ For more information, guides and documentation, see <https://wiki.trezor.io>.
 To enable Trezor support, add the following to your {file}`configuration.nix`:
 
 ```nix
-services.trezord.enable = true;
+{
+  services.trezord.enable = true;
+}
 ```
 
 This will add all necessary udev rules and start Trezor Bridge.
diff --git a/nixos/modules/services/networking/dsnet.md b/nixos/modules/services/networking/dsnet.md
index 3cac4c7e0e23..b93968e10048 100644
--- a/nixos/modules/services/networking/dsnet.md
+++ b/nixos/modules/services/networking/dsnet.md
@@ -12,18 +12,20 @@ This happens automatically when required.
 This way it is possible to decide what to let dnset manage and what parts you want to keep declaratively.
 
 ```nix
-services.dsnet = {
-  enable = true;
-  settings = {
-    ExternalHostname = "vpn.example.com";
-    Network = "10.171.90.0/24";
-    Network6 = "";
-    IP = "10.171.90.1";
-    IP6 = "";
-    DNS = "10.171.90.1";
-    Networks = [ "0.0.0.0/0" ];
+{
+  services.dsnet = {
+    enable = true;
+    settings = {
+      ExternalHostname = "vpn.example.com";
+      Network = "10.171.90.0/24";
+      Network6 = "";
+      IP = "10.171.90.1";
+      IP6 = "";
+      DNS = "10.171.90.1";
+      Networks = [ "0.0.0.0/0" ];
+    };
   };
-
+}
 ```
 
 See <https://github.com/naggie/dsnet> for more information.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
index 347c451843da..78d4901bc73a 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
@@ -28,7 +28,9 @@ Disable K3s instances on **all** hosts:
 In NixOS configuration, set:
 
 ```nix
- services.k3s.enable = false;
+{
+  services.k3s.enable = false;
+}
 ```
 
 Rebuild the NixOS configuration.
@@ -58,7 +60,9 @@ Ensure **all** K3s instances are stopped, because a single instance can re-seed
 Disable etcd database in NixOS configuration:
 
 ```nix
- services.etcd.enable = false;
+{
+  services.etcd.enable = false;
+}
 ```
 
 Rebuild NixOS.
@@ -91,9 +95,13 @@ See [k3s-io/k3s#2067](https://github.com/k3s-io/k3s/issues/2067).
 To fix the problem, you can add these things to your configuration.nix.
 
 ```nix
+{
   boot.kernelParams = [
-    "cgroup_enable=cpuset" "cgroup_memory=1" "cgroup_enable=memory"
+    "cgroup_enable=cpuset"
+    "cgroup_memory=1"
+    "cgroup_enable=memory"
   ];
+}
 ```
 
 ### FailedKillPod: failed to get network "cbr0" cached result
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
index b1beaf7afbe1..0548ff73b030 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
@@ -14,7 +14,9 @@ This article makes the following assumptions:
 Add the following NixOS configuration to enable the Intel driver (necessary on headless deployments):
 
 ```nix
-services.xserver.videoDrivers = [ "i915" ];
+{
+  services.xserver.videoDrivers = [ "i915" ];
+}
 ```
 
 After rebuilding the configuration, reboot the host for the driver to be assigned to the GPU.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
index d5dcf5485839..28da95593353 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
@@ -5,33 +5,37 @@
 ## Enable the Nvidia driver
 
 ```nix
-hardware.nvidia = {
-  open = true;
-  package = config.boot.kernelPackages.nvidiaPackages.stable; # change to match your kernel
-  nvidiaSettings = true;
-};
-
-# Hack for getting the nvidia driver recognized
-services.xserver = {
-  enable = false;
-  videoDrivers = [ "nvidia" ];
-};
-
-nixpkgs.config.allowUnfreePackages = [
-  "nvidia-x11"
-  "nvidia-settings"
-];
+{
+  hardware.nvidia = {
+    open = true;
+    package = config.boot.kernelPackages.nvidiaPackages.stable; # change to match your kernel
+    nvidiaSettings = true;
+  };
+
+  # Hack for getting the nvidia driver recognized
+  services.xserver = {
+    enable = false;
+    videoDrivers = [ "nvidia" ];
+  };
+
+  nixpkgs.config.allowUnfreePackages = [
+    "nvidia-x11"
+    "nvidia-settings"
+  ];
+}
 ```
 
 Also, enable the Nvidia container toolkit:
 
 ```nix
-hardware.nvidia-container-toolkit.enable = true;
-hardware.nvidia-container-toolkit.mount-nvidia-executables = true;
-
-environment.systemPackages = with pkgs; [
-  nvidia-container-toolkit
-];
+{
+  hardware.nvidia-container-toolkit.enable = true;
+  hardware.nvidia-container-toolkit.mount-nvidia-executables = true;
+
+  environment.systemPackages = with pkgs; [
+    nvidia-container-toolkit
+  ];
+}
 ```
 
 Rebuild your NixOS configuration.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 5d7cea4a4b3b..ac93164c5a18 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -7,11 +7,13 @@ The following are some NixOS specific considerations for specific storage mechan
 NixOS configuration required for Longhorn:
 
 ```nix
-environment.systemPackages = [ pkgs.nfs-utils ];
-services.openiscsi = {
-  enable = true;
-  name = "${config.networking.hostName}-initiatorhost";
-};
+{
+  environment.systemPackages = [ pkgs.nfs-utils ];
+  services.openiscsi = {
+    enable = true;
+    name = "${config.networking.hostName}-initiatorhost";
+  };
+}
 ```
 
 The Longhorn container has trouble with the NixOS path.
@@ -76,8 +78,10 @@ spec:
 NixOS configuration required for NFS:
 
 ```nix
-boot.supportedFilesystems = [ "nfs" ];
-services.rpcbind.enable = true;
+{
+  boot.supportedFilesystems = [ "nfs" ];
+  services.rpcbind.enable = true;
+}
 ```
 
 ## Rook/Ceph
@@ -85,7 +89,9 @@ services.rpcbind.enable = true;
 In order to support Rook/Ceph, the following NixOS kernelModule configuration is required:
 
 ```nix
+{
   boot.kernelModules = [ "rbd" ];
+}
 ```
 
 ## ZFS ContainerD Support
@@ -101,9 +107,7 @@ zfs create -o mountpoint=/var/lib/rancher/k3s/agent/containerd/io.containerd.sna
 You can now configure k3s to use zfs by passing the `--snapshotter` flag.
 
 ```nix
-services.k3s = {
-  ...
-  extraFlags = [
-    "--snapshotter=zfs"
-  ];
+{
+  services.k3s.extraFlags = [ "--snapshotter=zfs" ];
+}
 ```
