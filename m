From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixos/systemd: 262.2 -> 263
Date: Thu, 31 Dec 2026 11:24:27 +0000
Message-ID: <609787.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/9ba2cabf6774ad38872dd6243d0e331ca3030260
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112427.Pm6QPuEMw_jIrWTvVbr5QrdjfVfMMjBtaEAKi9Ka14E@z>

---
 nixos/modules/config/console.nix             | 12 ++++++++----
 nixos/modules/system/boot/systemd.nix        | 14 +++++++++-----
 nixos/modules/system/boot/systemd/initrd.nix |  4 ++++
 3 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 194b8d68bae5..bc7db2665733 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -176,11 +176,11 @@ in
             "/etc/vconsole.conf".source = vconsoleConf cfg.earlySetup;
             # Add everything if we want full console setup...
             "/etc/kbd" = lib.mkIf cfg.earlySetup {
-              source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share";
+              source = "${consoleEnv pkgs.kbd}/share";
             };
             # ...but only the keymaps if we don't
             "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) {
-              source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps";
+              source = "${consoleEnv pkgs.kbd}/share/keymaps";
             };
           };
           boot.initrd.systemd.additionalUpstreamUnits = [
@@ -188,8 +188,8 @@ in
           ];
           boot.initrd.systemd.storePaths = [
             "${config.boot.initrd.systemd.package}/lib/systemd/systemd-vconsole-setup"
-            "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
-            "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
+            "${pkgs.kbd}/bin/setfont"
+            "${pkgs.kbd}/bin/loadkeys"
           ]
           ++ lib.optionals (cfg.font != null && cfg.earlySetup && lib.hasPrefix builtins.storeDir cfg.font) [
             "${cfg.font}"
@@ -202,6 +202,10 @@ in
             "systemd-vconsole-setup.service"
           ];
 
+          # systemd-vconsole-setup reads loadkeys and setfont from PATH
+          boot.initrd.systemd.services."systemd-vconsole-setup".path = [ pkgs.kbd ];
+          systemd.services."systemd-vconsole-setup".path = [ pkgs.kbd ];
+
           # When imperative, seed /etc/vconsole.conf on first boot from declared
           # defaults so the keymap isn't lost before localectl is ever used
           systemd.tmpfiles.rules = lib.mkIf i18nCfg.imperativeLocale [
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8aa463fd50d0..6327b0b9e8b1 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -207,6 +207,7 @@ let
   ++ optionals cfg.package.withTimedated [
     "dbus-org.freedesktop.timedate1.service"
     "systemd-timedated.service"
+    "systemd-timedated.socket"
   ]
   ++ optionals cfg.package.withLocaled [
     "dbus-org.freedesktop.locale1.service"
@@ -839,7 +840,7 @@ in
     };
     systemd.services."modprobe@" = {
       restartIfChanged = false;
-      serviceConfig.ExecSearchPath = lib.makeBinPath [ pkgs.kmod ];
+      serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
     };
     systemd.services.systemd-random-seed.restartIfChanged = false;
     systemd.services.systemd-remount-fs.restartIfChanged = false;
@@ -857,10 +858,13 @@ in
     systemd.services.systemd-pstore.wantedBy = [ "sysinit.target" ]; # see #81138
 
     # NixOS has kernel modules in a different location, so override that here.
-    systemd.services.kmod-static-nodes.unitConfig.ConditionFileNotEmpty = [
-      "" # required to unset the previous value!
-      "/run/booted-system/kernel-modules/lib/modules/%v/modules.devname"
-    ];
+    systemd.services.kmod-static-nodes = {
+      unitConfig.ConditionFileNotEmpty = [
+        "" # required to unset the previous value!
+        "/run/booted-system/kernel-modules/lib/modules/%v/modules.devname"
+      ];
+      serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
+    };
 
     # Don't bother with certain units in containers.
     systemd.services.systemd-remount-fs.unitConfig.ConditionVirtualization = "!container";
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index a89f30e65500..098fbf182597 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -690,6 +690,10 @@ in
         serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
       };
 
+      services."kmod-static-nodes" = lib.mkIf withKmod {
+        serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
+      };
+
       services.initrd-find-nixos-closure = lib.mkIf (!config.system.nixos-init.enable) {
         description = "Find NixOS closure";
 
