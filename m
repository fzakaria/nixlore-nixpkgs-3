From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: Show that issue #45934 is fixed
Date: Tue, 24 Sep 2019 15:36:15 +0000
Message-ID: <69363.patch.277c5b18c5fb@nixpkgs.nixlore.dev>
In-Reply-To: <69363@nixpkgs.nixlore.dev>
References: <69363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69363/commits/277c5b18c5fbc75c8a47f552734661d80f98c06c
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed by the fact that we now read udev rules from $out in the
udev package
---
 nixos/tests/networkd-regression-45934.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 nixos/tests/networkd-regression-45934.nix

diff --git a/nixos/tests/networkd-regression-45934.nix b/nixos/tests/networkd-regression-45934.nix
new file mode 100644
index 000000000000..a9486c53acc3
--- /dev/null
+++ b/nixos/tests/networkd-regression-45934.nix
@@ -0,0 +1,13 @@
+import ./make-test.nix ({ pkgs, lib, ...} : {
+  machine = { ... }: {
+    networking.dhcpcd.enable = false;
+    systemd.network.enable = true;
+  };
+  testScript = ''
+    $machine->waitForUnit("default.target");
+    $machine->succeed("ip link add ve-lol type veth");
+    $machine->succeed("ip link add vz-lol type veth");
+    $machine->waitUntilSucceeds("networkctl status vz-lol | grep ${pkgs.systemd}/lib/systemd/network/80-container-ve.network");
+    $machine->waitUntilSucceeds("networkctl status vz-lol | grep ${pkgs.systemd}/lib/systemd/network/80-container-vz.network");
+  '';
+})
