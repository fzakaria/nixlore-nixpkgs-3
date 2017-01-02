From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add service for networkd-notify
Date: Mon, 02 Jan 2017 19:16:33 +0000
Message-ID: <21593.patch.1dabb158f6d2@nixpkgs.nixlore.dev>
In-Reply-To: <21593@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593/commits/1dabb158f6d27f4a5ae1fa38fc15b82662c048b8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/networkd-notify.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 nixos/modules/services/desktops/networkd-notify.nix

diff --git a/nixos/modules/services/desktops/networkd-notify.nix b/nixos/modules/services/desktops/networkd-notify.nix
new file mode 100644
index 000000000000..b0cc7729dc16
--- /dev/null
+++ b/nixos/modules/services/desktops/networkd-notify.nix
@@ -0,0 +1,43 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  ###### interface
+
+  options = {
+
+    services.networkd-notify = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the networkd-notify script.
+          Make sure to enable a desktop-notification service like dunst as well.
+        '';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.networkd-notify.enable {
+
+    environment.systemPackages = [ pkgs.networkd-notify ];
+
+    systemd.services.networkd-notify = {
+      description = "networkd desktop notification";
+      wantedBy    = [ "multi-user.target" ];
+    };
+
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+  };
+
+}
+
