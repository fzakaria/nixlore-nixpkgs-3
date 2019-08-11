From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualisation/ec2-instance-connect: init module
Date: Sun, 11 Aug 2019 07:13:00 +0000
Message-ID: <66463.patch.df54f0fab44d@nixpkgs.nixlore.dev>
In-Reply-To: <66463@nixpkgs.nixlore.dev>
References: <66463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66463/commits/df54f0fab44d1978cf3c5245444d104442b8e604
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-image.nix |  7 ++-
 .../virtualisation/ec2-instance-connect.nix   | 47 +++++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/virtualisation/ec2-instance-connect.nix

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index d67790702f1f..5a4bad1b4190 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -17,7 +17,12 @@ let
 in
 
 {
-  imports = [ ../profiles/headless.nix ./ec2-data.nix ./amazon-init.nix ];
+  imports = [
+    ../profiles/headless.nix
+    ./amazon-init.nix
+    ./ec2-data.nix
+    ./ec2-instance-connect.nix
+  ];
 
   config = {
 
diff --git a/nixos/modules/virtualisation/ec2-instance-connect.nix b/nixos/modules/virtualisation/ec2-instance-connect.nix
new file mode 100644
index 000000000000..0ac48aeaf1f9
--- /dev/null
+++ b/nixos/modules/virtualisation/ec2-instance-connect.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.ec2.instance-connect;
+in
+{
+  options = {
+    ec2.instance-connect.enable = lib.mkEnableOption "EC2 Instance Connect";
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.ec2-instance-connect = {
+      isSystemUser = true;
+    };
+
+    systemd.services.ec2-intance-connect = {
+      description = "EC2 Instance Connect Host Key Harvesting";
+      after = [ "ssh.service" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.ec2-instance-connect}/bin/eic_harvest_hostkeys";
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+    };
+
+    services.openssh.extraConfig = ''
+      AuthorizedKeysCommand /etc/ssh/authorized_keys_command_eic_run_authorized_keys %u %f
+      AuthorizedKeysCommandUser ec2-instance-connect
+    '';
+
+    # Ugly: sshd refuses to start if a store path is given because
+    # /nix/store is group-writable.  So indirect by a symlink.
+    # Another instance of this is found in the Google OS Login module
+    environment.etc."ssh/authorized_keys_command_eic_run_authorized_keys" = {
+      mode = "0755";
+      text = ''
+        #!/bin/sh
+        exec ${pkgs.ec2-instance-connect}/bin/eic_run_authorized_keys "$@"
+      '';
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ thefloweringash ];
+  };
+}
