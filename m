From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/nixos-init: honour createBinSh, createUsrBinEnv and modprobeConfig.enable
Date: Thu, 04 Jun 2026 11:17:15 +0000
Message-ID: <527922.patch.0ffaff1234be@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/0ffaff1234be4fa4949a0a502da56a8bafb37107
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix     |  7 ++++---
 .../system/activation/activation-script.nix     |  3 ++-
 nixos/modules/system/activation/nixos-init.nix  | 17 ++++++++++++-----
 3 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index d477709b20d2..940ca525e930 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -200,9 +200,10 @@ in
       visible = false;
       description = ''
         The shell executable that is linked system-wide to
-        `/bin/sh`. Please note that NixOS assumes all
-        over the place that shell to be Bash, so override the default
-        setting only if you know exactly what you're doing.
+        `/bin/sh`. When set to `null`, `/bin/sh` is removed at
+        activation. Please note that NixOS assumes all over the place
+        that shell to be Bash, so override the default setting only if
+        you know exactly what you're doing.
       '';
     };
 
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 529b7e96c953..0d7d167e933e 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -237,7 +237,8 @@ in
       visible = false;
       description = ''
         The {manpage}`env(1)` executable that is linked system-wide to
-        `/usr/bin/env`.
+        `/usr/bin/env`. When set to `null`, `/usr/bin/env` is removed
+        at activation.
       '';
     };
 
diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 1838b4330d07..b0558747ea0e 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -7,6 +7,9 @@
 
 let
   cfg = config.system.nixos-init;
+
+  # nixos-init removes the link if the path is empty.
+  pathOrEmpty = path: if path == null then "" else "${path}";
 in
 {
   options.system.nixos-init = {
@@ -24,15 +27,19 @@ in
     {
       boot.bootspec.extensions = {
         "org.nixos.nixos-init.v1" = {
+          nix_store_mount_opts = config.boot.nixStoreMountOpts;
+        }
+        // lib.optionalAttrs config.boot.kernel.enable {
           firmware = "${config.hardware.firmware}/lib/firmware";
+        }
+        // lib.optionalAttrs config.boot.modprobeConfig.enable {
           modprobe_binary = "${pkgs.kmod}/bin/modprobe";
-          nix_store_mount_opts = config.boot.nixStoreMountOpts;
         }
-        // lib.optionalAttrs (config.environment.createBinSh && config.environment.binsh != null) {
-          sh_binary = config.environment.binsh;
+        // lib.optionalAttrs config.environment.createBinSh {
+          sh_binary = pathOrEmpty config.environment.binsh;
         }
-        // lib.optionalAttrs (config.environment.createUsrBinEnv && config.environment.usrbinenv != null) {
-          env_binary = config.environment.usrbinenv;
+        // lib.optionalAttrs config.environment.createUsrBinEnv {
+          env_binary = pathOrEmpty config.environment.usrbinenv;
         }
         // lib.optionalAttrs config.system.etc.overlay.enable {
           etc_metadata_image = config.system.build.etcMetadataImage;
