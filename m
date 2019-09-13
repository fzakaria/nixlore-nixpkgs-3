From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/afterburn: init, use for openstack
Date: Fri, 13 Sep 2019 19:56:39 +0000
Message-ID: <68702.patch.da2d657d3061@nixpkgs.nixlore.dev>
In-Reply-To: <68702@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702/commits/da2d657d30611d57bcdedd3333166d03dd11bca2
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the services.afterburn.{enable,provider} options.
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/system/afterburn.nix   | 79 +++++++++++++++++++
 .../virtualisation/openstack-config.nix       | 20 +----
 .../openstack-metadata-fetcher.nix            | 21 -----
 nixos/tests/openstack-image.nix               | 22 ++++--
 5 files changed, 97 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/services/system/afterburn.nix
 delete mode 100644 nixos/modules/virtualisation/openstack-metadata-fetcher.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f226194efd56..55fd61ffe20d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -857,6 +857,7 @@
   ./services/security/usbguard.nix
   ./services/security/vault.nix
   ./services/security/yubikey-agent.nix
+  ./services/system/afterburn.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
diff --git a/nixos/modules/services/system/afterburn.nix b/nixos/modules/services/system/afterburn.nix
new file mode 100644
index 000000000000..1b372d3ea839
--- /dev/null
+++ b/nixos/modules/services/system/afterburn.nix
@@ -0,0 +1,79 @@
+{ config, lib, pkgs, ... }:
+let
+  inherit (lib) mkIf mkEnableOption mkOption;
+  inherit (lib.types) enum;
+  cfg = config.services.afterburn;
+  needsCheckin = provider: provider == "azure";
+  needsFirstBootCheckin = provider: provider == "packet";
+in
+{
+  options = {
+    services.afterburn = {
+      enable = mkEnableOption "afterburn";
+      provider = mkOption {
+        description = ''
+          Sets ignition.platform.id=$provider on the kernel commandline.
+        '';
+        # TODO: can this also be null, and left to the user to set?
+        type = enum [
+          "aliyun"
+          "aws"
+          "azure"
+          "cloudstack-configdrive"
+          "cloudstack-metadata"
+          "digitalocean"
+          "exoscale"
+          "gcp"
+          "ibmcloud"
+          "ibmcloud-classic"
+          "openstack"
+          "openstack-metadata"
+          "packet"
+          "vultr"
+        ];
+      };
+      # TODO: make ssh pubkeys configurable?
+      # TODO: enable and make network units configurable?
+      # TODO: check nixos/modules/virtualisation/{brightbox-image,digital-ocean-config,ec2-metadata-fetcher}.nix
+    };
+  };
+  config = mkIf cfg.enable {
+    boot.kernelParams = mkIf (cfg.provider != null) [ "ignition.platform.id=${cfg.provider}" ];
+    systemd = {
+      # As of now, afterburn provides the following units.
+      # Most of them are conditional on ignition.platform.id being passed in the command line,
+      # so they can be added to multi-user.target unconditionally.
+      # - afterburn-{firstboot-}checkin.service:
+      #   Only applies for azure/packet (as of now).
+      #   Tells the provider the machine booted up successfully.
+      #   For afterburn-firstboot-checkin, we also need ConditionFirstBoot= to work.
+      # - afterburn.service:
+      #   Populates a EnvironmentFile at /run/metadata/afterburn.
+      #   Meant to be pulled in by other units that want to read from there.
+      # - afterburn-sshkeys@.service:
+      #   Template unit. Distro needs to enable a afterburn-sshkeys@$username.
+      #   We might want to expose the list of users in a config option.
+      #   Needs a fix for #80933, possible fix at #115549.
+      #   Has Install.DefaultInstance=root, and Install.RequiredBy=afterburn-sshkeys.target,
+      #   needs to be verified to work as expected on NixOS.
+      # - afterburn-sshkeys.target:
+      #   Syncronizes afterburn-sshkeys@.service units, has a Install.RequiredBy=multi-user.target.
+      #   ^ To my understanding, this means that afterburn-sshkeys@.service is implicitly always enabled
+      #   Certainly needs some testing on our side.
+
+      packages = [ pkgs.afterburn ];
+      # Workaround for the fact that ConditionFirstBoot= doesn't work in NixOS currently.
+      # TODO(arianvp): Verify this is really broken, provide a VM test repro.
+      # #77607 might suggest it should work.
+      services."afterburn-firstboot-checkin" = {
+        unitConfig.ConditionPathExists = "!/var/lib/afterburn-firstboot-checkin/completed";
+        serviceConfig = {
+          StateDirectory = "afterburn-firstboot-checkin";
+          ExecStartPost = "${pkgs.coreutils}/bin/touch /var/lib/afterburn-firstboot-checkin/completed";
+        };
+      };
+      services."afterburn-sshkeys@root".enable = true;
+    };
+    services.openssh.authorizedKeysFiles = [ ".ssh/authorized_keys.d/afterburn" ];
+  };
+}
diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index d01e0f23aba1..4d3b0604304c 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -1,7 +1,6 @@
 { pkgs, lib, ... }:
 
 with lib;
-
 let
   metadataFetcher = import ./openstack-metadata-fetcher.nix {
     targetRoot = "/";
@@ -13,7 +12,7 @@ in
     ../profiles/qemu-guest.nix
     ../profiles/headless.nix
     # The Openstack Metadata service exposes data on an EC2 API also.
-    ./ec2-data.nix
+    # We use afterburn for most metadata, except the NixOS specific extensions, which are handled by amazon-init.nix
     ./amazon-init.nix
   ];
 
@@ -39,20 +38,7 @@ in
     # Force getting the hostname from Openstack metadata.
     networking.hostName = mkDefault "";
 
-    systemd.services.openstack-init = {
-      path = [ pkgs.wget ];
-      description = "Fetch Metadata on startup";
-      wantedBy = [ "multi-user.target" ];
-      before = [ "apply-ec2-data.service" "amazon-init.service"];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-      script = metadataFetcher;
-      restartIfChanged = false;
-      unitConfig.X-StopOnRemoval = false;
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-    };
+    services.afterburn.enable = true;
+    services.afterburn.provider = "cloudstack-configdrive";
   };
 }
diff --git a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix b/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
deleted file mode 100644
index 8c191397cf9a..000000000000
--- a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ targetRoot, wgetExtraOptions }:
-
-# OpenStack's metadata service aims to be EC2-compatible. Where
-# possible, try to keep the set of fetched metadata in sync with
-# ./ec2-metadata-fetcher.nix .
-''
-  metaDir=${targetRoot}etc/ec2-metadata
-  mkdir -m 0755 -p "$metaDir"
-  rm -f "$metaDir/*"
-
-  echo "getting instance metadata..."
-
-  wget_imds() {
-    wget ${wgetExtraOptions} "$@"
-  }
-
-  wget_imds -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
-  wget_imds -O "$metaDir/user-data" http://169.254.169.254/1.0/user-data && chmod 600 "$metaDir/user-data"
-  wget_imds -O "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
-  wget_imds -O "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
-''
diff --git a/nixos/tests/openstack-image.nix b/nixos/tests/openstack-image.nix
index 0b57dfb8e7eb..670a0e5218be 100644
--- a/nixos/tests/openstack-image.nix
+++ b/nixos/tests/openstack-image.nix
@@ -1,13 +1,12 @@
-{ system ? builtins.currentSystem,
-  config ? {},
-  pkgs ? import ../.. { inherit system config; }
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
 with pkgs.lib;
 
 with import common/ec2.nix { inherit makeTest pkgs; };
-
 let
   image = (import ../lib/eval-config.nix {
     inherit system;
@@ -29,21 +28,28 @@ let
   snakeOilPrivateKeyFile = pkgs.writeText "private-key" snakeOilPrivateKey;
   snakeOilPublicKey = sshKeys.snakeOilPublicKey;
 
-in {
+in
+{
   metadata = makeEc2Test {
     name = "openstack-ec2-metadata";
     inherit image;
     sshPublicKey = snakeOilPublicKey;
     userData = ''
       SSH_HOST_ED25519_KEY_PUB:${snakeOilPublicKey}
-      SSH_HOST_ED25519_KEY:${replaceStrings ["\n"] ["|"] snakeOilPrivateKey}
+      SSH_HOST_ED25519_KEY:${replaceStrings [ "\n" ] [ "|" ] snakeOilPrivateKey}
     '';
     script = ''
       machine.start()
-      machine.wait_for_file("/etc/ec2-metadata/user-data")
       machine.wait_for_unit("sshd.service")
 
-      machine.succeed("grep unknown /etc/ec2-metadata/ami-manifest-path")
+      # afterburn.service usually isn't enabled by default, but pulled in as needed by dependent services.
+      # machine.wait_for_unit("afterburn.service")
+
+      # Test ssh keys from metadata are applied
+      # We can't wait for the afterburn-sshkeys@root.service due to #62155, so
+      # we wait for the authorized keys file to be created.
+      # machine.wait_for_unit("afterburn-sshkeys@root.service")
+      machine.wait_for_file("/root/.ssh/authorized_keys.d/afterburn")
 
       # We have no keys configured on the client side yet, so this should fail
       machine.fail("ssh -o BatchMode=yes localhost exit")
