From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ksm: cleanup script and unit file. helps #73095
Date: Wed, 20 Nov 2019 17:21:59 +0000
Message-ID: <73823.patch.5f11c3681705@nixpkgs.nixlore.dev>
In-Reply-To: <73823@nixpkgs.nixlore.dev>
References: <73823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73823/commits/5f11c36817058c8903d8ae0a6906fa2eb786bb6b
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/ksm.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/hardware/ksm.nix b/nixos/modules/hardware/ksm.nix
index 0938dbdc1101..d815aa51db7b 100644
--- a/nixos/modules/hardware/ksm.nix
+++ b/nixos/modules/hardware/ksm.nix
@@ -11,7 +11,7 @@ in {
   ];
 
   options.hardware.ksm = {
-    enable = mkEnableOption "Kernel Same-Page Merging";
+    enable = mkEnableOption "Kernel Samepage Merging";
     sleep = mkOption {
       type = types.nullOr types.int;
       default = null;
@@ -23,15 +23,14 @@ in {
   };
 
   config = mkIf cfg.enable {
-    systemd.services.enable-ksm = {
-      description = "Enable Kernel Same-Page Merging";
+    systemd.services.ksm = {
+      description = "Kernel Samepage Merging";
       wantedBy = [ "multi-user.target" ];
-      after = [ "systemd-udev-settle.service" ];
+      unitConfig.ConditionPathExists = "/sys/kernel/mm/ksm";
+      unitConfig.ConditionVirtualization = "no";
       script = ''
-        if [ -e /sys/kernel/mm/ksm ]; then
-          echo 1 > /sys/kernel/mm/ksm/run
-          ${optionalString (cfg.sleep != null) ''echo ${toString cfg.sleep} > /sys/kernel/mm/ksm/sleep_millisecs''}
-        fi
+        echo 1 > /sys/kernel/mm/ksm/run
+        ${optionalString (cfg.sleep != null) ''echo ${toString cfg.sleep} > /sys/kernel/mm/ksm/sleep_millisecs''}
       '';
     };
   };
