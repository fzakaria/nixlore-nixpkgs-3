From: "Florian Engel" <florianengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/isync init
Date: Thu, 21 Mar 2019 22:55:36 +0000
Message-ID: <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
In-Reply-To: <58088@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088/commits/4e25ace5b1a2372d4f601318c74e3d83da967dea
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/isync.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 nixos/modules/services/mail/isync.nix

diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
new file mode 100644
index 000000000000..0c60c39f1f02
--- /dev/null
+++ b/nixos/modules/services/mail/isync.nix
@@ -0,0 +1,65 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.isync;
+in {
+
+  options.services.isync = {
+    enable = mkEnableOption "Isync, a software to dispose your mailbox(es) as a local Maildir(s)";
+
+    install = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to install a user service for Isync. Once
+        the service is started, emails will be fetched automatically.
+
+        The service must be manually started for each user with
+        <command>systemctl --user start isync</command> or globally through
+        <option>services.isync.enable</option>.
+      '';
+   };
+
+    path = mkOption {
+      type = types.listOf types.path;
+      default = [];
+      example = literalExample "[ pkgs.pass pkgs.bash pkgs.notmuch ]";
+      description = "List of derivations to put in Isync's path.";
+    };
+
+    onCalendar = mkOption {
+      type = types.str;
+      default = "*:0/3"; # every 3 minutes
+      description = "How often is isync started. Default is <literal>*:0/3</literal> meaning every 3 minutes. See <refentrytitle>systemd.time</refentrytitle<manvolnum>7</manvolnum> for more information about the format.";
+    };
+
+    timeoutStartSec = mkOption {
+      type = types.str;
+      default = "120sec"; # Kill if still alive after 2 minutes
+      description = "How long waiting for isync before killing it. Default is '120sec' meaning every 2 minutes. See <refentrytitle>systemd.time</refentrytitle<manvolnum>7</manvolnum> for more information about the format.";
+    };
+  };
+  config = mkIf (cfg.enable || cfg.install) {
+    systemd.user.services.isync = {
+      description = "Isync: a software to dispose your mailbox(es) as a local Maildir(s)";
+      serviceConfig = {
+        Type      = "oneshot";
+        ExecStart = "${pkgs.isync}/bin/mbsync -Va";
+        TimeoutStartSec = cfg.timeoutStartSec;
+      };
+      path = cfg.path;
+    };
+    environment.systemPackages = [ pkgs.isync ];
+    systemd.user.timers.isync = {
+      description = "isync timer";
+      timerConfig               = {
+        OnCalendar = cfg.onCalendar;
+        # start immediately after computer is started:
+        Persistent = "true";
+      };
+      wantedBy = mkIf cfg.enable [ "default.target" ];
+    };
+  };
+}
