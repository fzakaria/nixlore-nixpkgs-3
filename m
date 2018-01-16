From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds support xen domU lightweight containers
Date: Tue, 16 Jan 2018 06:25:30 +0000
Message-ID: <33922.patch.505471a35dd3@nixpkgs.nixlore.dev>
In-Reply-To: <33922@nixpkgs.nixlore.dev>
References: <33922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33922/commits/505471a35dd36be3ef8ef0b041074831ab8a6eaf
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When runnign nixOS in a xen setup without it's own
kernel (the kernel and initrd are provided by the host)
we need to use init-scripts (/sbin/init) instead of grub
and have no kernel.

This adds support to run nixOS on DomainFactorys
(df.eu) JiffyBoxs with the "PV-Kernel".
---
 nixos/modules/system/activation/top-level.nix       |  2 +-
 nixos/modules/system/boot/kernel.nix                | 13 ++++++++++++-
 nixos/modules/system/boot/loader/grub/grub.nix      |  2 +-
 .../system/boot/loader/init-script/init-script.nix  |  5 ++++-
 nixos/modules/system/boot/modprobe.nix              |  2 +-
 nixos/modules/system/boot/stage-1.nix               |  2 +-
 6 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 0c50241f2edf..b819e4d8b77c 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -35,7 +35,7 @@ let
 
       # Containers don't have their own kernel or initrd.  They boot
       # directly into stage 2.
-      ${optionalString (!config.boot.isContainer) ''
+      ${optionalString (!config.boot.isContainer && !config.boot.usePvKernel) ''
         if [ ! -f ${kernelPath} ]; then
           echo "The bootloader cannot find the proper kernel image."
           echo "(Expecting ${kernelPath})"
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 90074a1ba77b..f8a4b0abd8dc 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -21,6 +21,17 @@ in
 
   options = {
 
+    boot.usePvKernel = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether this NixOS machine is a lightweight domU running
+        the paravirtualized kernel provided by dom0.  This is the
+        case if your host provides you with a kernel and initrd,
+        and you can not bring your own.
+      '';
+    };
+
     boot.kernelPackages = mkOption {
       default = pkgs.linuxPackages;
       apply = kernelPackages: kernelPackages.extend (self: super: {
@@ -158,7 +169,7 @@ in
 
   ###### implementation
 
-  config = mkIf (!config.boot.isContainer) {
+  config = mkIf (!config.boot.isContainer && !config.boot.usePvKernel) {
 
     system.build = { inherit kernel; };
 
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 9056121fa7d1..f6d7a680454f 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -90,7 +90,7 @@ in
     boot.loader.grub = {
 
       enable = mkOption {
-        default = !config.boot.isContainer;
+        default = !config.boot.isContainer && !config.boot.usePvKernel;
         type = types.bool;
         description = ''
           Whether to enable the GNU GRUB boot loader.
diff --git a/nixos/modules/system/boot/loader/init-script/init-script.nix b/nixos/modules/system/boot/loader/init-script/init-script.nix
index 374d9524ff1e..eceb12f9d5c0 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script.nix
+++ b/nixos/modules/system/boot/loader/init-script/init-script.nix
@@ -22,7 +22,10 @@ in
     boot.loader.initScript = {
 
       enable = mkOption {
-        default = false;
+        # When being booted in as a xen domU
+        # with a provided kernel and initrd,
+        # we need the /sbin/init script.
+        default = config.boot.usePvKernel;
         type = types.bool;
         description = ''
           Some systems require a /sbin/init script which is started.
diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index b915a98d5375..c0ce599050d3 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -39,7 +39,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf (!config.boot.isContainer) {
+  config = mkIf (!config.boot.isContainer && !config.boot.usePvKernel) {
 
     environment.etc."modprobe.d/ubuntu.conf".source = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
 
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index d6e3e3a87d01..b535b09b2832 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -480,7 +480,7 @@ in
 
   };
 
-  config = mkIf (!config.boot.isContainer) {
+  config = mkIf (!config.boot.isContainer && !config.boot.usePvKernel) {
     assertions = [
       { assertion = any (fs: fs.mountPoint == "/") fileSystems;
         message = "The ‘fileSystems’ option does not specify your root file system.";
