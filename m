From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "cpu-freq: Try powersave if ondemand is not available"
Date: Mon, 26 Dec 2016 10:03:30 +0000
Message-ID: <21423.patch.40eb275b7e5b@nixpkgs.nixlore.dev>
In-Reply-To: <21423@nixpkgs.nixlore.dev>
References: <21423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21423/commits/40eb275b7e5bd37480b53279868bfb57fce803c3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4dc56db37e32dcfecd667ebbf88263e47b296097.
---
 nixos/modules/config/power-management.nix |  4 ++--
 nixos/modules/tasks/cpu-freq.nix          | 17 ++++++-----------
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index d4d8b22eae44..fbd7867a0953 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -69,8 +69,8 @@ in
 
   config = mkIf cfg.enable {
 
-    # ondemand governor is not available on sandy bridge or later Intel CPUs
-    powerManagement.cpuFreqGovernor = mkDefault [ "ondemand" "powersave" ];
+    # FIXME: Implement powersave governor for sandy bridge or later Intel CPUs
+    powerManagement.cpuFreqGovernor = mkDefault "ondemand";
 
     systemd.targets.post-resume = {
       description = "Post-Resume Actions";
diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
index c559bb78f070..5f8b5df52acf 100644
--- a/nixos/modules/tasks/cpu-freq.nix
+++ b/nixos/modules/tasks/cpu-freq.nix
@@ -13,9 +13,9 @@ in
   options = {
 
     powerManagement.cpuFreqGovernor = mkOption {
-      type = types.listOf types.str;
-      default = [];
-      example = [ "ondemand" ];
+      type = types.nullOr types.str;
+      default = null;
+      example = "ondemand";
       description = ''
         Configure the governor used to regulate the frequence of the
         available CPUs. By default, the kernel configures the
@@ -28,9 +28,9 @@ in
 
   ###### implementation
 
-  config = mkIf (!config.boot.isContainer && config.powerManagement.cpuFreqGovernor != []) {
+  config = mkIf (!config.boot.isContainer && config.powerManagement.cpuFreqGovernor != null) {
 
-    boot.kernelModules = map (x: "cpufreq_" + x) cfg.cpuFreqGovernor;
+    boot.kernelModules = [ "cpufreq_${cfg.cpuFreqGovernor}" ];
 
     environment.systemPackages = [ cpupower ];
 
@@ -43,12 +43,7 @@ in
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = "yes";
-        ExecStart = ''
-          ${pkgs.bash}/bin/sh -c \
-          "for i in ${toString cfg.cpuFreqGovernor}; do \
-            ${cpupower}/bin/cpupower frequency-set -g $i && break; \
-          done"
-        '';
+        ExecStart = "${cpupower}/bin/cpupower frequency-set -g ${cfg.cpuFreqGovernor}";
         SuccessExitStatus = "0 237";
       };
     };
