From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualbox-image: format bool params to on/off
Date: Sat, 22 Feb 2020 15:24:42 +0000
Message-ID: <80807.patch.1d92613af663@nixpkgs.nixlore.dev>
In-Reply-To: <80807@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807/commits/1d92613af6632627a2e2dd1cc09885027909f7e5
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/virtualbox-image.nix       | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 788b4d9d9761..2941ab0c7824 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -3,11 +3,11 @@
 with lib;
 
 let
-
   cfg = config.virtualbox;
 
+  toOnOff = k: v:
+    [ (lib.cli.mkDefaultOptionName k) (if p == true then "on" else "off") ];
 in {
-
   options = {
     virtualbox = {
       baseImageSize = mkOption {
@@ -49,8 +49,8 @@ in {
         type = with types; attrsOf (oneOf [ str int bool (listOf str) ]);
         example = {
           audio = "alsa";
-          rtcuseutc = "on";
-          usb = "off";
+          rtcuseutc = true;
+          usb = false;
         };
         description = ''
           Parameters passed to the Virtualbox appliance.
@@ -65,19 +65,19 @@ in {
 
     virtualbox.params = mkMerge [
       (mapAttrs (name: mkDefault) {
-        acpi = "on";
+        acpi = true;
         vram = 32;
         nictype1 = "virtio";
         nic1 = "nat";
         audiocontroller = "ac97";
         audio = "alsa";
-        audioout = "on";
-        rtcuseutc = "on";
-        usb = "on";
-        usbehci = "on";
+        audioout = true;
+        rtcuseutc = true;
+        usb = true;
+        usbehci = true;
         mouse = "usbtablet";
       })
-      (mkIf (pkgs.stdenv.hostPlatform.system == "i686-linux") { pae = "on"; })
+      (mkIf (pkgs.stdenv.hostPlatform.system == "i686-linux") { pae = true; })
     ];
 
     system.build.virtualBoxOVA = import ../../lib/make-disk-image.nix {
@@ -101,7 +101,7 @@ in {
             --ostype ${if pkgs.stdenv.hostPlatform.system == "x86_64-linux" then "Linux26_64" else "Linux26"}
           VBoxManage modifyvm "$vmName" \
             --memory ${toString cfg.memorySize} \
-            ${lib.cli.toGNUCommandLineShell { } cfg.params}
+            ${lib.cli.toGNUCommandLineShell { mkBool = toOnOff; } cfg.params}
           VBoxManage storagectl "$vmName" --name SATA --add sata --portcount 4 --bootable on --hostiocache on
           VBoxManage storageattach "$vmName" --storagectl SATA --port 0 --device 0 --type hdd \
             --medium disk.vmdk
