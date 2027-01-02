From: =?utf-8?q?Bastian_Mei=C3=9Fner?= <bastian@phntxx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/git-pages: init module
Date: Sat, 02 Jan 2027 12:20:10 +0000
Message-ID: <610525.patch.5f62f5236fe0@nixpkgs.nixlore.dev>
In-Reply-To: <610525@nixpkgs.nixlore.dev>
References: <610525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610525/commits/5f62f5236fe0db6b2cd5bbde62d51ee7e2599e4a
X-GitHub-Login: phntxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit creates a new module for git-pages.
---
 maintainers/maintainer-list.nix               |   6 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/git-pages.nix     | 267 ++++++++++++++++++
 4 files changed, 276 insertions(+)
 create mode 100644 nixos/modules/services/misc/git-pages.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fef975e32b2b..fda669debb35 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23915,6 +23915,12 @@
     githubId = 185956030;
     name = "phluxjr";
   };
+  phntxx = {
+    email = "hello@phntxx.com";
+    github = "phntxx";
+    githubId = 8216940;
+    name = "phntxx";
+  };
   pho = {
     email = "phofin@gmail.com";
     github = "pho";
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..56efc421e75c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -32,6 +32,8 @@
 
 - [openGym](https://github.com/DuarteSantos8/openGym), a self-hosted workout tracker with a web app for logging gym routines and workouts. Available as [services.opengym](#opt-services.opengym.enable).
 
+- [git-pages](https://git-pages.org), a static site server designed to be scalable and performant. Available as [services.git-pages](#opt-services.git-pages.enable)
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..d65d6e3a47fd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -931,6 +931,7 @@
   ./services/misc/fstrim.nix
   ./services/misc/gammu-smsd.nix
   ./services/misc/geoipupdate.nix
+  ./services/misc/git-pages.nix
   ./services/misc/gitea.nix
   ./services/misc/gitlab/container-registry.nix
   ./services/misc/gitlab/default.nix
diff --git a/nixos/modules/services/misc/git-pages.nix b/nixos/modules/services/misc/git-pages.nix
new file mode 100644
index 000000000000..f7984e781374
--- /dev/null
+++ b/nixos/modules/services/misc/git-pages.nix
@@ -0,0 +1,267 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) literalExpression types;
+
+  cfg = config.services.git-pages;
+in
+{
+  options = {
+    services.git-pages = {
+      enable = lib.mkEnableOption "git-pages static site server";
+      package = lib.mkPackageOption pkgs "git-pages" { };
+
+      openFirewall = lib.mkOption {
+        type = types.bool;
+        default = false;
+        exmaple = true;
+        description = ''
+          Whether to open the firewall for git-pages ports (default TCP/3000, TCP/3001 and TCP/3002).
+          Use `networking.firewall.allowedTCPPorts` instead if you changed the git-pages ports in your configuration.
+        '';
+      };
+
+      user = lib.mkOption {
+        type = types.str;
+        default = "git-pages";
+        example = "git-pages";
+        description = ''
+          User account under which to run git-pages.
+          The user will automatically be created if it doesn't yet exist.
+        '';
+      };
+      group = lib.mkOption {
+        type = types.str;
+        default = cfg.user;
+        defaultText = literalExpression "config.services.git-pages.user";
+        example = "git-pages";
+        description = ''
+          Group under which to run git-pages. Only used when `services.git-pages.user` is set.
+
+          The group will automatically be created if it doesn't yet exist.
+        '';
+      };
+
+      dataDir = lib.mkOption {
+        type = types.path;
+        default = "/var/lib/git-pages";
+        example = "/var/lib/git-pages";
+        description = ''
+          Data directory for git-pages.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = with types; nullOr attrs;
+        default = null;
+        example = { };
+        description = ''
+          Settings for git-pages, that will then be converted into a config.toml.
+          See https://git-pages.org/running-a-server/ for possible configuration options.
+        '';
+      };
+
+      environment = lib.mkOption {
+        type = types.attrs;
+        default = { };
+        example = { };
+        description = ''
+          Settings for git-pages, which will be added as environment variables.
+          See https://git-pages.org/running-a-server/ for possible configuration options.
+        '';
+      };
+
+      expiration = {
+        enable = lib.mkEnableOption ''
+          Enable support for expiring pages.
+          See https://git-pages.org/running-a-server/#expiring-sites
+        '';
+        schedule = lib.mkOption {
+          type = types.str;
+          default = "hourly";
+          example = "hourly";
+          description = ''
+            Expiration timer schedule. According to [the git-pages documentation](https://git-pages.org/running-a-server/#expiring-sites),
+            this interval must be no more than 12 hours.
+
+            See [systemd.time](https://www.freedesktop.org/software/systemd/man/latest/systemd.time.html#Calendar%20Events)
+            for possible options.
+          '';
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    users = {
+      users.${cfg.user} = {
+        inherit (cfg) home;
+        isSystemUser = true;
+        group = cfg.group;
+      };
+      groups.${cfg.group} = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      3000
+      3001
+      3002
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd = {
+
+      services =
+        let
+          config =
+            if cfg.settings != null then (pkgs.formats.toml { }.generate "config.toml" cfg.settings) else null;
+          configText = if config != null then "-config ${config}" else "";
+
+        in
+        {
+
+          git-pages = {
+            description = "git-pages";
+            after = [ "network.target" ];
+            wantedBy = [ "multi-user.target" ];
+            path = [ cfg.package ];
+            environment = cfg.environment;
+
+            serviceConfig = {
+              ExecStart = "${lib.getExe cfg.package} ${configText}";
+
+              User = cfg.user;
+              Group = cfg.group;
+              WorkingDirectory = cfg.dataDir;
+              ReadWritePaths = [ cfg.dataDir ];
+
+              # Hardening bits
+              AmbientCapabilities = "";
+              CapabilityBoundingSet = "";
+              DevicePolicy = "closed";
+              DynamicUser = true;
+              LockPersonality = true;
+              MemoryDenyWriteExecute = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateTmp = true;
+              PrivateUsers = true;
+              ProcSubset = "pid";
+              ProtectClock = true;
+              ProtectControlGroups = true;
+              ProtectHome = true;
+              ProtectHostname = true;
+              ProtectKernelLogs = true;
+              ProtectKernelModules = true;
+              ProtectKernelTunables = true;
+              ProtectProc = "invisible";
+              RestrictAddressFamilies = [
+                "AF_INET"
+                "AF_INET6"
+                "AF_NETLINK"
+                "AF_UNIX"
+              ];
+              RestrictNamespaces = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              SystemCallFilter = lib.concatStringsSep " " [
+                "~" # Blocklist
+                "@clock"
+                "@cpu-emulation"
+                "@debug"
+                "@module"
+                "@mount"
+                "@obsolete"
+                "@privileged"
+                "@raw-io"
+                "@reboot"
+                "@resources"
+                "@swap"
+              ];
+              UMask = "0077";
+            };
+          };
+
+          git-pages-expire-sites = lib.mkIf cfg.expiration.enable {
+            description = "git-pages";
+            after = [ "network.target" ];
+            wantedBy = [ "multi-user.target" ];
+            path = [ cfg.package ];
+            environment = cfg.environment;
+
+            serviceConfig = {
+              ExecStart = "${lib.getExe cfg.package} ${configText} -expire-sites";
+
+              Type = "oneshot";
+              User = cfg.user;
+              Group = cfg.group;
+              WorkingDirectory = cfg.dataDir;
+              ReadWritePaths = [ cfg.dataDir ];
+
+              # Hardening bits
+              AmbientCapabilities = "";
+              CapabilityBoundingSet = "";
+              DevicePolicy = "closed";
+              DynamicUser = true;
+              LockPersonality = true;
+              MemoryDenyWriteExecute = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateTmp = true;
+              PrivateUsers = true;
+              ProcSubset = "pid";
+              ProtectClock = true;
+              ProtectControlGroups = true;
+              ProtectHome = true;
+              ProtectHostname = true;
+              ProtectKernelLogs = true;
+              ProtectKernelModules = true;
+              ProtectKernelTunables = true;
+              ProtectProc = "invisible";
+              RestrictAddressFamilies = [
+                "AF_INET"
+                "AF_INET6"
+                "AF_NETLINK"
+                "AF_UNIX"
+              ];
+              RestrictNamespaces = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              SystemCallFilter = lib.concatStringsSep " " [
+                "~" # Blocklist
+                "@clock"
+                "@cpu-emulation"
+                "@debug"
+                "@module"
+                "@mount"
+                "@obsolete"
+                "@privileged"
+                "@raw-io"
+                "@reboot"
+                "@resources"
+                "@swap"
+              ];
+              UMask = "0077";
+            };
+          };
+        };
+
+      timers.git-pages-expire-sites = lib.mkIf cfg.expiration.enable {
+        timerConfig = {
+          OnCalendar = cfg.expiration.schedule;
+          Persistent = cfg.persistent;
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    phntxx
+  ];
+}
