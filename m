From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pxe: init (WIP)
Date: Thu, 26 Mar 2020 19:08:52 +0000
Message-ID: <83443.patch.f83561564454@nixpkgs.nixlore.dev>
In-Reply-To: <83443@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443/commits/f83561564454e4d346b3427105706a5cf3730680
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/netboot.nix | 29 +++++++++++++++++++
 nixos/modules/services/networking/pxe.nix     | 27 +++++++++++++++++
 3 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/services/networking/netboot.nix
 create mode 100644 nixos/modules/services/networking/pxe.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5adbc26522cf..858d961bb6a7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -694,6 +694,7 @@
   ./services/networking/prayer.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/pxe.nix
   ./services/networking/quagga.nix
   ./services/networking/quassel.nix
   ./services/networking/quorum.nix
diff --git a/nixos/modules/services/networking/netboot.nix b/nixos/modules/services/networking/netboot.nix
new file mode 100644
index 000000000000..c8557f9681b0
--- /dev/null
+++ b/nixos/modules/services/networking/netboot.nix
@@ -0,0 +1,29 @@
+{ config, pkgs, lib }:
+
+let
+  configuration = with lib; {
+    imports = [
+        (pkgs.path + "/nixos/modules/installer/netboot/netboot-minimal.nix")
+    ];
+    ## Some useful options for setting up a new system
+    services.mingetty.autologinUser = mkForce "root";
+    # Enable sshd which gets disabled by netboot-minimal.nix
+    systemd.services.sshd.wantedBy = mkOverride 0 [ "multi-user.target" ];
+    # users.users.root.openssh.authorizedKeys.keys = [ ... ];
+    # i18n.consoleKeyMap = "de";
+  };
+
+  nixos = import (pkgs.path + "/nixos") {
+    inherit configuration;
+    # system = ...;
+  };
+in
+  pkgs.symlinkJoin {
+    name = "netboot";
+    paths = with nixos.config.system.build; [
+      netbootRamdisk
+      kernel
+      netbootIpxeScript
+    ];
+    preferLocalBuild = true;
+  }
diff --git a/nixos/modules/services/networking/pxe.nix b/nixos/modules/services/networking/pxe.nix
new file mode 100644
index 000000000000..3da5545e61cf
--- /dev/null
+++ b/nixos/modules/services/networking/pxe.nix
@@ -0,0 +1,27 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.pxe;
+  netboot = pkgs.callPackage ./netboot.nix {};
+in
+{
+  meta.maintainers = with maintainers; [ bbigras ];
+
+  options = {
+    services.pxe = {
+      enable = mkEnableOption "Pxe";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.pixiecore = {
+      enable = true;
+      mode = "boot";
+      kernel = "${netboot}/bzImage";
+      port = 8080;
+      statusPort = 8080;
+    };
+  };
+}
