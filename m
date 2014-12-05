From: "Tino Breddin" <dev.can.i@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add dropbox systemd service
Date: Fri, 05 Dec 2014 15:42:25 +0000
Message-ID: <5234.patch.447803089f78@nixpkgs.nixlore.dev>
In-Reply-To: <5234@nixpkgs.nixlore.dev>
References: <5234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5234/commits/447803089f7865f99c7d820baceaa1516358b1d3
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/dropbox.nix | 49 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/services/networking/dropbox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e94cfeaf8d3b..86923b1c2be6 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -231,6 +231,7 @@
   ./services/networking/dhcpd.nix
   ./services/networking/dnscrypt-proxy.nix
   ./services/networking/dnsmasq.nix
+  ./services/networking/dropbox.nix
   ./services/networking/ejabberd.nix
   ./services/networking/firewall.nix
   ./services/networking/flashpolicyd.nix
diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
new file mode 100644
index 000000000000..2c748d626d5c
--- /dev/null
+++ b/nixos/modules/services/networking/dropbox.nix
@@ -0,0 +1,49 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dropbox;
+in
+{
+
+  ###### interface
+
+  options = {
+    services.dropbox = {
+      enable = mkOption {
+        default = false;
+        description = ''
+          Whether to enable the local dropbox service. You'll need to run dropbox 
+          manually once to setup your account credentials.
+        '';
+      };
+      user = mkOption {
+        default = "dropbox";
+        description = ''
+          Dropbox will be run under this user (user must exist,
+          this can be your user name).
+        '';
+      };
+
+
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    systemd.services.dropbox =
+      {
+        description = "dropbox service";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Restart = "always";
+          PermissionsStartOnly = true;
+          User = "${cfg.user}";
+          ExecStart = "${pkgs.dropbox}/bin/dropbox";
+        };
+      };
+  };
+}
