From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wip module
Date: Sun, 20 Jan 2019 18:10:54 +0000
Message-ID: <54381.patch.ced5f1ef8456@nixpkgs.nixlore.dev>
In-Reply-To: <54381@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381/commits/ced5f1ef8456ae74f843785db056e4888a3f4cb6
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/backup/acts.nix | 46 ++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/services/backup/acts.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bc8bcc0cd8f6..ac035f1d78f1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -190,6 +190,7 @@
   ./services/audio/snapserver.nix
   ./services/audio/squeezelite.nix
   ./services/audio/ympd.nix
+  ./services/backup/acts.nix
   ./services/backup/automysqlbackup.nix
   ./services/backup/bacula.nix
   ./services/backup/borgbackup.nix
diff --git a/nixos/modules/services/backup/acts.nix b/nixos/modules/services/backup/acts.nix
new file mode 100644
index 000000000000..9aff0d68700d
--- /dev/null
+++ b/nixos/modules/services/backup/acts.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.acts;
+  pkg = pkgs.acts;
+  user = "acts";
+  group = "acts";
+
+  inherit (lib) mkEnableOption mkIf mkOption types;
+in
+  {
+    # interface
+    options = {
+      services.acts = {
+        enable = mkEnableOption "acts";
+
+        calendar = mkOption {
+          type = types.str;
+          default = "daily";
+          description = ''
+            Configures when to run the backups using systemd.time syntax
+          '';
+        };
+      };
+    };
+
+    # implementation
+    config = {
+      systemd.services.acts = {
+        description= "acts tarsnap backup service";
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = "${pkg}/bin/acts";
+        };
+      };
+
+      systemd.timers.acts = {
+        description = "acts timer";
+        wantedBy = [ "timers.target" ];
+        timerConfig = {
+          OnCalendar = cfg.calendar;
+          Persistent = "true";
+        };
+      };
+    };
+  }
