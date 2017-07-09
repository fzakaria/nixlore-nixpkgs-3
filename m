From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/auditd: init at 2.7.6
Date: Sun, 09 Jul 2017 15:39:08 +0000
Message-ID: <27261.patch.4bb403ce31e5@nixpkgs.nixlore.dev>
In-Reply-To: <27261@nixpkgs.nixlore.dev>
References: <27261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27261/commits/4bb403ce31e5658d6bbd11eb42af7aae3381ef8b
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#11864 Support Linux audit subsystem
Add the auditd.service as NixOS module to be able to
generate profiles from /var/log/audit/audit.log
with apparmor-utils.

auditd needs the folder /var/log/audit to be present on start
so this is generated in ExecPreStart.

auditd starts with -s nochange so that effective audit processing
is managed by the audit.service.
---
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/security/auditd.nix | 39 +++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/modules/security/auditd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a2add1b3e435..3aeb1225ae5a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -116,6 +116,7 @@
   ./security/apparmor.nix
   ./security/apparmor-suid.nix
   ./security/audit.nix
+  ./security/auditd.nix
   ./security/ca.nix
   ./security/chromium-suid-sandbox.nix
   ./security/dhparams.nix
diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
new file mode 100644
index 000000000000..997144b78b4e
--- /dev/null
+++ b/nixos/modules/security/auditd.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.security.auditd;
+in {
+  options = {
+    security.auditd = {
+      enable = mkOption {
+        type        = types.enum [ false true ];
+        default     = false;
+        description = ''
+          Whether to enable the Linux Audit daemon.
+        '';
+      };
+    };
+  };
+
+  config = {
+    systemd.services.auditd = mkIf cfg.enable {
+      description = "Linux Audit daemon";
+      wantedBy = [ "basic.target" ];
+
+      unitConfig = {
+        ConditionVirtualization = "!container";
+        ConditionSecurity = [ "audit" ];
+      };
+
+
+      path = [ pkgs.audit ];
+
+      serviceConfig = {
+        ExecStartPre="${pkgs.coreutils}/bin/mkdir -p /var/log/audit";
+        ExecStart = "${pkgs.audit}/bin/auditd -l -n -s nochange";
+      };
+    };
+  };
+}
