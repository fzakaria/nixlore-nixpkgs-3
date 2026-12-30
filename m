From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networkd: disable wait-online without an uplink
Date: Wed, 30 Dec 2026 16:54:19 +0000
Message-ID: <609499.patch.5f7363888a3d@nixpkgs.nixlore.dev>
In-Reply-To: <609499@nixpkgs.nixlore.dev>
References: <609499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609499/commits/5f7363888a3dd8b9d8a4ce449e22c22032edf4f1
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/services/networking/netplan.nix |  1 +
 nixos/modules/services/system/cloud-init.nix  |  5 ++-
 nixos/modules/system/boot/networkd.nix        | 38 +++++++++++++++----
 nixos/modules/virtualisation/proxmox-lxc.nix  |  2 +
 5 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..cd2c3e4326a9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -70,6 +70,9 @@
 
 - `services.redshift` has been renamed to `services.gammastep`; `services.redshift` remains as an alias but will use `pkgs.gammastep` instead.
 
+- [](#opt-systemd.network.wait-online.enable) now defaults to `false` if none of the networks in [](#opt-systemd.network.networks) are managed and required for the system to be online.
+  If your networks are configured outside of NixOS, set it to `true`.
+
 - `services.forgejo.dump` has been removed because the implementation is inefficient, flawed, and upstream is in the progress of removing it.
   See <https://wiki.nixos.org/wiki/Forgejo> and <https://forgejo.org/docs/latest/admin/setup/backup/> for more information and alternatives.
 
diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
index a4ab0f901f55..0c78a40a7247 100644
--- a/nixos/modules/services/networking/netplan.nix
+++ b/nixos/modules/services/networking/netplan.nix
@@ -56,6 +56,7 @@ in
     systemd = {
       packages = [ cfg.package ];
       services.netplan-configure.wantedBy = [ "sysinit.target" ];
+      network.wait-online.enable = lib.mkIf networkdEnabled (lib.mkDefault true);
     };
   };
 }
diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
index d99a3af8fb07..e8a597d3af31 100644
--- a/nixos/modules/services/system/cloud-init.nix
+++ b/nixos/modules/services/system/cloud-init.nix
@@ -171,7 +171,10 @@ in
     environment.etc."cloud/cloud.cfg" =
       if cfg.config == "" then { source = cfgfile; } else { text = cfg.config; };
 
-    systemd.network.enable = lib.mkIf cfg.network.enable true;
+    systemd.network = lib.mkIf cfg.network.enable {
+      enable = true;
+      wait-online.enable = lib.mkDefault true;
+    };
 
     systemd.services.cloud-init-local = {
       description = "Initial cloud-init job (pre-networking)";
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index e3cedb7bb2ed..61da05956708 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4027,7 +4027,19 @@ let
       }) (attrNames cfg.units)
     );
 
-  commonOptions = visible: {
+  isUplink =
+    network:
+    network.enable
+    && !elem (network.linkConfig.Unmanaged or false) [
+      true
+      "yes"
+    ]
+    && !elem (network.linkConfig.RequiredForOnline or true) [
+      false
+      "no"
+    ];
+
+  commonOptions = visible: waitOnlineDefault: {
 
     enable = mkOption {
       default = false;
@@ -4097,16 +4109,20 @@ let
     wait-online = {
       enable = mkOption {
         type = types.bool;
-        default = true;
+        inherit (waitOnlineDefault) default defaultText;
         example = false;
         description = ''
           Whether to enable the systemd-networkd-wait-online service.
 
           systemd-networkd-wait-online can timeout and fail if there are no network interfaces
-          available for it to manage. When systemd-networkd is enabled but a different service is
-          responsible for managing the system's internet connection (for example, NetworkManager or
-          connman are used to manage WiFi connections), this service is unnecessary and can be
-          disabled.
+          available for it to manage. By default, NixOS only enables it if systemd-networkd manages
+          at least one network which is required for the system to be online
+          (`linkConfig.RequiredForOnline` is not `false` or `"no"`). When systemd-networkd is enabled
+          but a different service is responsible for managing the system's internet connection (for
+          example, NetworkManager or connman are used to manage WiFi connections), this service is
+          unnecessary and should be disabled.
+
+          Enable this option explicitly if the networks are configured at runtime.
         '';
       };
       anyInterface = mkOption {
@@ -4353,8 +4369,14 @@ in
   imports = [ stage1Options ];
 
   options = {
-    systemd.network = commonOptions true;
-    boot.initrd.systemd.network = commonOptions "shallow";
+    systemd.network = commonOptions true {
+      default = any isUplink (attrValues config.systemd.network.networks);
+      defaultText = literalMD "`true` if any network is managed and required for the system to be online";
+    };
+    boot.initrd.systemd.network = commonOptions "shallow" {
+      default = true;
+      defaultText = literalExpression "true";
+    };
   };
 
   config = mkMerge [
diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index 585debb5fa4b..4ec53025f052 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -91,6 +91,8 @@ with lib;
         hostName = mkIf (!cfg.manageHostName) (mkForce "");
       };
 
+      systemd.network.wait-online.enable = mkIf (!cfg.manageNetwork) (mkDefault true);
+
       # unprivileged LXCs can't set net.ipv4.ping_group_range
       security.wrappers.ping = mkIf (!cfg.privileged) {
         owner = "root";
