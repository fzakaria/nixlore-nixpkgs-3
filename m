From: "Simon Weber" <sweber2342@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zigbee2mqtt: add minimal test
Date: Wed, 30 Oct 2019 19:50:00 +0000
Message-ID: <72320.patch.3dc3f019cff2@nixpkgs.nixlore.dev>
In-Reply-To: <72320@nixpkgs.nixlore.dev>
References: <72320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72320/commits/3dc3f019cff248525d38287eeeeb6df2a910b305
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zigbee2mqtt.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 nixos/tests/zigbee2mqtt.nix

diff --git a/nixos/tests/zigbee2mqtt.nix b/nixos/tests/zigbee2mqtt.nix
new file mode 100644
index 000000000000..b7bb21f9227a
--- /dev/null
+++ b/nixos/tests/zigbee2mqtt.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+  {
+    machine = { pkgs, ... }:
+      {
+        services.zigbee2mqtt = {
+          enable = true;
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("zigbee2mqtt.service")
+      machine.wait_until_fails("systemctl status zigbee2mqtt.service")
+      machine.succeed(
+          "journalctl -eu zigbee2mqtt | grep \"Error: Error while opening serialport 'Error: Error: No such file or directory, cannot open /dev/ttyACM0'\""
+      )
+    '';
+  }
+)
