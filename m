From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/nixos-init: add options to decide whether to set /bin/sh and /usr/bin/env during activation
Date: Thu, 04 Jun 2026 11:17:17 +0000
Message-ID: <527922.patch.4b05a36a1bb5@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/4b05a36a1bb5d734f4dadefcfb743d8bfa2398e8
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix        |  7 ++++---
 .../system/activation/activation-script.nix        |  3 ++-
 nixos/modules/system/activation/nixos-init.nix     | 14 +++++++++-----
 3 files changed, 15 insertions(+), 9 deletions(-)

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
index 1838b4330d07..be49b0135f4a 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -24,15 +24,19 @@ in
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
+          sh_binary = toString config.environment.binsh;
         }
-        // lib.optionalAttrs (config.environment.createUsrBinEnv && config.environment.usrbinenv != null) {
-          env_binary = config.environment.usrbinenv;
+        // lib.optionalAttrs config.environment.createUsrBinEnv {
+          env_binary = toString config.environment.usrbinenv;
         }
         // lib.optionalAttrs config.system.etc.overlay.enable {
           etc_metadata_image = config.system.build.etcMetadataImage;
