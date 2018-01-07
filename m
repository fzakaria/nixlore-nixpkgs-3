From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/intel-microcode: Added configuration option to select microcode package
Date: Sun, 07 Jan 2018 11:07:38 +0000
Message-ID: <33563.patch.bf0aa386deab@nixpkgs.nixlore.dev>
In-Reply-To: <33563@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563/commits/bf0aa386deabf4c60dc2e56620acd14e7a2215a5
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/cpu/intel-microcode.nix  | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/hardware/cpu/intel-microcode.nix b/nixos/modules/hardware/cpu/intel-microcode.nix
index acce565fd808..a6a5be6f192a 100644
--- a/nixos/modules/hardware/cpu/intel-microcode.nix
+++ b/nixos/modules/hardware/cpu/intel-microcode.nix
@@ -7,15 +7,22 @@ with lib;
   ###### interface
 
   options = {
-
-    hardware.cpu.intel.updateMicrocode = mkOption {
-      default = false;
-      type = types.bool;
-      description = ''
-        Update the CPU microcode for Intel processors.
-      '';
+    hardware.cpu.intel = {
+      updateMicrocode = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Update the CPU microcode for Intel processors.
+        '';
+      };
+      microcodePackage = mkOption {
+        default = pkgs.microcodeIntel;
+        defaultText = "pkgs.microcodeIntel";
+        type = types.package;
+        example = "pkgs.microcodeIntelDebian";
+        description = "Microcode update package.";
+      };
     };
-
   };
 
 
@@ -23,7 +30,7 @@ with lib;
 
   config = mkIf config.hardware.cpu.intel.updateMicrocode {
     # Microcode updates must be the first item prepended in the initrd
-    boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
+    boot.initrd.prepend = mkOrder 1 [ "${config.hardware.cpu.intel.microcodePackage}/intel-ucode.img" ];
   };
 
 }
