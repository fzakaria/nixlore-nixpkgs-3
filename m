From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] boot/stage-1: rename network interfaces in stage 1
Date: Sun, 22 Apr 2018 09:26:51 +0000
Message-ID: <39329.patch.89ec4f2b5405@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/89ec4f2b5405fd4e6e033244255c3287c32d4383
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if networking.usePredictableInterfaceNames=true
and system.stateVersion >= 18.09
---
 nixos/modules/system/boot/stage-1.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index f58b68cb3353..f5f864921179 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -195,9 +195,11 @@ let
       fi
     ''; # */
 
+  # use same rules as stage 2 for renaming network interfaces to predictable names
+  netSetupLinkRules = ../../services/hardware/80-net-setup-link.rules;
 
   udevRules = pkgs.runCommand "udev-rules"
-    { allowedReferences = [ extraUtils ]; }
+    { allowedReferences = [ netSetupLinkRules extraUtils ]; }
     ''
       mkdir -p $out
 
@@ -206,6 +208,12 @@ let
       cp -v ${udev}/lib/udev/rules.d/60-cdrom_id.rules $out/
       cp -v ${udev}/lib/udev/rules.d/60-persistent-storage.rules $out/
       cp -v ${udev}/lib/udev/rules.d/80-drivers.rules $out/
+      # rename interfaces to predictable names in stage 1 for newer configs
+      ${optionalString (config.networking.usePredictableInterfaceNames &&
+                        lib.versionAtLeast config.system.stateVersion "18.09") ''
+        cp -v ${udev}/lib/udev/rules.d/75-net-description.rules $out/
+        cp -v ${netSetupLinkRules} $out/80-net-setup-link.rules
+      ''}
       cp -v ${pkgs.lvm2}/lib/udev/rules.d/*.rules $out/
       ${config.boot.initrd.extraUdevRulesCommands}
 
