From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cpuminer-cryptonight: drop
Date: Wed, 30 Dec 2026 15:49:34 +0000
Message-ID: <609481.patch.5aaaddad0a9b@nixpkgs.nixlore.dev>
In-Reply-To: <609481@nixpkgs.nixlore.dev>
References: <609481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609481/commits/5aaaddad0a9b0972f31ee19efd330b92fab1d52d
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module has been broken since 2022, when pkgs.cpuminer-multi
was dropped. Since then, enabling it does not evaluate.

Assisted-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2705.section.md   |  3 +
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 .../services/misc/cpuminer-cryptonight.nix    | 68 -------------------
 4 files changed, 6 insertions(+), 69 deletions(-)
 delete mode 100644 nixos/modules/services/misc/cpuminer-cryptonight.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..2606a01ab269 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -129,6 +129,9 @@
   `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
   If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
 
+- The `services.cpuminer-cryptonight` module has been removed because it has been broken since 2022, when the `cpuminer-multi`
+  package was removed.
+
 - `machine.shell_interact()` was removed from the NixOS test-driver. Use the [SSH backdoor instead](#sec-nixos-test-ssh-access).
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..82866b4f797a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -905,7 +905,6 @@
   ./services/misc/comfyui.nix
   ./services/misc/confd.nix
   ./services/misc/conman.nix
-  ./services/misc/cpuminer-cryptonight.nix
   ./services/misc/devmon.nix
   ./services/misc/devpi-server.nix
   ./services/misc/dictd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 9a485f3f6b9d..ef09c900946c 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -628,6 +628,9 @@ in
     (mkRemovedOptionModule [ "services" "sharkey" ] ''
       services.sharkey has been removed together with pkgs.sharkey.
     '')
+    (mkRemovedOptionModule [ "services" "cpuminer-cryptonight" ] ''
+      The corresponding package was removed from nixpkgs in 2022.
+    '')
     (mkRemovedOptionModule [ "boot" "loader" "refind" ] ''
       boot.loader.refind has been removed together with pkgs.refind because rEFInd was unmaintained.
     '')
diff --git a/nixos/modules/services/misc/cpuminer-cryptonight.nix b/nixos/modules/services/misc/cpuminer-cryptonight.nix
deleted file mode 100644
index a06077497e22..000000000000
--- a/nixos/modules/services/misc/cpuminer-cryptonight.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.cpuminer-cryptonight;
-
-  json = builtins.toJSON (
-    cfg
-    // {
-      enable = null;
-      threads = if cfg.threads == 0 then null else toString cfg.threads;
-    }
-  );
-
-  confFile = builtins.toFile "cpuminer.json" json;
-in
-{
-
-  options = {
-
-    services.cpuminer-cryptonight = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable the cpuminer cryptonight miner.
-        '';
-      };
-      url = lib.mkOption {
-        type = lib.types.str;
-        description = "URL of mining server";
-      };
-      user = lib.mkOption {
-        type = lib.types.str;
-        description = "Username for mining server";
-      };
-      pass = lib.mkOption {
-        type = lib.types.str;
-        default = "x";
-        description = "Password for mining server";
-      };
-      threads = lib.mkOption {
-        type = lib.types.ints.unsigned;
-        default = 0;
-        description = "Number of miner threads, defaults to available processors";
-      };
-    };
-
-  };
-
-  config = lib.mkIf config.services.cpuminer-cryptonight.enable {
-
-    systemd.services.cpuminer-cryptonight = {
-      description = "Cryptonight cpuminer";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.cpuminer-multi}/bin/minerd --syslog --config=${confFile}";
-        User = "nobody";
-      };
-    };
-
-  };
-
-}
