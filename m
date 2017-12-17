From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos: move system.autoUpgrade
Date: Sun, 17 Dec 2017 21:13:22 +0000
Message-ID: <32776.patch.a459d0d0c78d@nixpkgs.nixlore.dev>
In-Reply-To: <32776@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776/commits/a459d0d0c78d248aca961230c636b1ac77719528
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not installer-specific
---
 .../modules/installer/tools/auto-upgrade.nix  | 92 -------------------
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/system/base/auto-upgrade.nix    | 92 +++++++++++++++++++
 3 files changed, 93 insertions(+), 93 deletions(-)
 delete mode 100644 nixos/modules/installer/tools/auto-upgrade.nix
 create mode 100644 nixos/modules/system/base/auto-upgrade.nix

diff --git a/nixos/modules/installer/tools/auto-upgrade.nix b/nixos/modules/installer/tools/auto-upgrade.nix
deleted file mode 100644
index 7b756b70e2fc..000000000000
--- a/nixos/modules/installer/tools/auto-upgrade.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let cfg = config.system.autoUpgrade; in
-
-{
-
-  options = {
-
-    system.autoUpgrade = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to periodically upgrade NixOS to the latest
-          version. If enabled, a systemd timer will run
-          <literal>nixos-rebuild switch --upgrade</literal> once a
-          day.
-        '';
-      };
-
-      channel = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = https://nixos.org/channels/nixos-14.12-small;
-        description = ''
-          The URI of the NixOS channel to use for automatic
-          upgrades. By default, this is the channel set using
-          <command>nix-channel</command> (run <literal>nix-channel
-          --list</literal> to see the current value).
-        '';
-      };
-
-      flags = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        example = [ "-I" "stuff=/home/alice/nixos-stuff" "--option" "extra-binary-caches" "http://my-cache.example.org/" ];
-        description = ''
-          Any additional flags passed to <command>nixos-rebuild</command>.
-        '';
-      };
-
-      dates = mkOption {
-        default = "04:40";
-        type = types.str;
-        description = ''
-          Specification (in the format described by
-          <citerefentry><refentrytitle>systemd.time</refentrytitle>
-          <manvolnum>7</manvolnum></citerefentry>) of the time at
-          which the update will occur.
-        '';
-      };
-
-    };
-
-  };
-
-  config = {
-
-    system.autoUpgrade.flags =
-      [ "--no-build-output" ]
-      ++ (if cfg.channel == null
-          then [ "--upgrade" ]
-          else [ "-I" "nixpkgs=${cfg.channel}/nixexprs.tar.xz" ]);
-
-    systemd.services.nixos-upgrade = {
-      description = "NixOS Upgrade";
-
-      restartIfChanged = false;
-      unitConfig.X-StopOnRemoval = false;
-
-      serviceConfig.Type = "oneshot";
-
-      environment = config.nix.envVars //
-        { inherit (config.environment.sessionVariables) NIX_PATH;
-          HOME = "/root";
-        } // config.networking.proxy.envVars;
-
-      path = [ pkgs.gnutar pkgs.xz.bin config.nix.package.out ];
-
-      script = ''
-        ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
-      '';
-
-      startAt = optional cfg.enable cfg.dates;
-    };
-
-  };
-
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a9a9e95a0c8b..1c042f0198f3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -53,7 +53,6 @@
   ./i18n/input-method/ibus.nix
   ./i18n/input-method/nabi.nix
   ./i18n/input-method/uim.nix
-  ./installer/tools/auto-upgrade.nix
   ./misc/assertions.nix
   ./misc/crashdump.nix
   ./misc/extra-arguments.nix
@@ -676,6 +675,7 @@
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
   ./system/activation/top-level.nix
+  ./system/base/auto-upgrade.nix
   ./system/base/tools.nix
   ./system/boot/coredump.nix
   ./system/boot/emergency-mode.nix
diff --git a/nixos/modules/system/base/auto-upgrade.nix b/nixos/modules/system/base/auto-upgrade.nix
new file mode 100644
index 000000000000..7b756b70e2fc
--- /dev/null
+++ b/nixos/modules/system/base/auto-upgrade.nix
@@ -0,0 +1,92 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.system.autoUpgrade; in
+
+{
+
+  options = {
+
+    system.autoUpgrade = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to periodically upgrade NixOS to the latest
+          version. If enabled, a systemd timer will run
+          <literal>nixos-rebuild switch --upgrade</literal> once a
+          day.
+        '';
+      };
+
+      channel = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = https://nixos.org/channels/nixos-14.12-small;
+        description = ''
+          The URI of the NixOS channel to use for automatic
+          upgrades. By default, this is the channel set using
+          <command>nix-channel</command> (run <literal>nix-channel
+          --list</literal> to see the current value).
+        '';
+      };
+
+      flags = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = [ "-I" "stuff=/home/alice/nixos-stuff" "--option" "extra-binary-caches" "http://my-cache.example.org/" ];
+        description = ''
+          Any additional flags passed to <command>nixos-rebuild</command>.
+        '';
+      };
+
+      dates = mkOption {
+        default = "04:40";
+        type = types.str;
+        description = ''
+          Specification (in the format described by
+          <citerefentry><refentrytitle>systemd.time</refentrytitle>
+          <manvolnum>7</manvolnum></citerefentry>) of the time at
+          which the update will occur.
+        '';
+      };
+
+    };
+
+  };
+
+  config = {
+
+    system.autoUpgrade.flags =
+      [ "--no-build-output" ]
+      ++ (if cfg.channel == null
+          then [ "--upgrade" ]
+          else [ "-I" "nixpkgs=${cfg.channel}/nixexprs.tar.xz" ]);
+
+    systemd.services.nixos-upgrade = {
+      description = "NixOS Upgrade";
+
+      restartIfChanged = false;
+      unitConfig.X-StopOnRemoval = false;
+
+      serviceConfig.Type = "oneshot";
+
+      environment = config.nix.envVars //
+        { inherit (config.environment.sessionVariables) NIX_PATH;
+          HOME = "/root";
+        } // config.networking.proxy.envVars;
+
+      path = [ pkgs.gnutar pkgs.xz.bin config.nix.package.out ];
+
+      script = ''
+        ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
+      '';
+
+      startAt = optional cfg.enable cfg.dates;
+    };
+
+  };
+
+}
