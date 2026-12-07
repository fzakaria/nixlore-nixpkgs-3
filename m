From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/networkmanager: test network-online with a late device
Date: Mon, 07 Dec 2026 13:05:34 +0000
Message-ID: <598758.patch.a3508a657e0c@nixpkgs.nixlore.dev>
In-Reply-To: <598758@nixpkgs.nixlore.dev>
References: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758/commits/a3508a657e0cfa3191943625a0a140d132ade47f
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/networking/networkmanager.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index b6581f244841..510c4b92b779 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -207,6 +207,46 @@ let
         client.wait_until_succeeds("ping -c 1 fd00:1234:5678:1::23")
       '';
     };
+    lateDevice = {
+      name = "lateDevice";
+      nodes.client = clientConfig {
+        # Like a NIC whose driver loads late: keep virtio_net from autoloading, load it 5s into boot.
+        boot.kernelParams = [ "modprobe.blacklist=virtio_net" ];
+        systemd.services.load-nic = {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig.Type = "oneshot";
+          script = "sleep 5; ${pkgs.kmod}/bin/modprobe virtio_net";
+        };
+        networking.networkmanager.ensureProfiles.profiles.default = {
+          connection.wait-device-timeout = 30000;
+          ipv4.method = "manual";
+          ipv4.addresses = "192.168.1.42/24";
+        };
+        systemd.services.after-network-online = {
+          wantedBy = [ "multi-user.target" ];
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          script = "${pkgs.iproute2}/bin/ip addr show dev eth1 | grep -q 192.168.1.42";
+        };
+      };
+      testScript = ''
+        client.wait_for_unit("multi-user.target")
+
+        with subtest("network-online.target waits for the late device of a declarative profile"):
+            client.succeed("systemctl is-active after-network-online.service")
+
+        with subtest("Profiles are reloaded when NetworkManager is already running"):
+            client.succeed("rm /run/NetworkManager/system-connections/default.nmconnection")
+            client.succeed("nmcli connection reload")
+            client.fail("nmcli connection show default")
+            client.succeed("systemctl restart NetworkManager-ensure-profiles.service")
+            client.succeed("nmcli connection show default")
+      '';
+    };
     eap =
       let
         toBase64Blob =
