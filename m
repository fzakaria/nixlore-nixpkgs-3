From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add security.firejail
Date: Wed, 20 Aug 2014 14:55:02 +0000
Message-ID: <3692.patch.b0dc90d122b8@nixpkgs.nixlore.dev>
In-Reply-To: <3692@nixpkgs.nixlore.dev>
References: <3692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3692/commits/b0dc90d122b87792a8e1d217e52cffb3ad5b39b3
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firejail requires a setuid wrapper to
permit use by non-privileged users.
This patch adds a module whose sole purpose
is to install such a wrapper.
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/security/firejail.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/security/firejail.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 453899175e01..3ecf1895af42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -67,6 +67,7 @@
   ./security/apparmor-suid.nix
   ./security/ca.nix
   ./security/duosec.nix
+  ./security/firejail.nix
   ./security/grsecurity.nix
   ./security/pam.nix
   ./security/pam_usb.nix
diff --git a/nixos/modules/security/firejail.nix b/nixos/modules/security/firejail.nix
new file mode 100644
index 000000000000..56cfcf60f7ab
--- /dev/null
+++ b/nixos/modules/security/firejail.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.security.firejail;
+in
+{
+  options = {
+    security.firejail = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable firejail support, a lightweight solution for running
+          untrusted applications in a restricted environment.
+
+          This option will install the firejail program along with a
+          setuid wrapper which permits use by non-privileged users.
+        '';
+      };
+    };
+  };
+
+  config = {
+     environment.systemPackages = [ pkgs.firejail ];
+     security.setuidPrograms    = [ "firejail" ];
+  };
+}
