From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixos: added machinectl test
Date: Wed, 25 Sep 2019 22:33:36 +0000
Message-ID: <69439.patch.65792923afe7@nixpkgs.nixlore.dev>
In-Reply-To: <69439@nixpkgs.nixlore.dev>
References: <69439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69439/commits/65792923afe7b48708b59c57c380c0e35cb836af
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/nixos-install-simple   | 19 ++++++++++++
 nixos/tests/systemd-machinectl.nix | 49 ++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100755 nixos/tests/nixos-install-simple
 create mode 100644 nixos/tests/systemd-machinectl.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 60762de76d33..86aafd02685b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -260,6 +260,7 @@ in
   syncthing-relay = handleTest ./syncthing-relay.nix {};
   systemd = handleTest ./systemd.nix {};
   systemd-confinement = handleTest ./systemd-confinement.nix {};
+  systemd-machinectl = handleTest ./systemd-machinectl.nix {};
   systemd-timesyncd = handleTest ./systemd-timesyncd.nix {};
   systemd-networkd-wireguard = handleTest ./systemd-networkd-wireguard.nix {};
   pdns-recursor = handleTest ./pdns-recursor.nix {};
diff --git a/nixos/tests/nixos-install-simple b/nixos/tests/nixos-install-simple
new file mode 100755
index 000000000000..c6044eeffb15
--- /dev/null
+++ b/nixos/tests/nixos-install-simple
@@ -0,0 +1,19 @@
+#!/bin/sh -eux
+
+mkdir -p "$1"
+
+ROOT="$(readlink -f $1)"
+SYSTEM="$(readlink -f ${2:-./result})"
+
+# create root folders
+mkdir -p "$ROOT/etc" "$ROOT/boot"
+
+# install NixOS
+nix-env --store "$ROOT" \
+  --extra-substituters "auto?trusted=1" \
+  -p "$ROOT/nix/var/nix/profiles/system" --set "$SYSTEM"
+
+# activate NixOS
+touch "$ROOT/etc/NIXOS"
+nixos-enter --root "$ROOT" \
+  -- /run/current-system/bin/switch-to-configuration boot
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
new file mode 100644
index 000000000000..f28941bca5ae
--- /dev/null
+++ b/nixos/tests/systemd-machinectl.nix
@@ -0,0 +1,49 @@
+import ./make-test.nix (let
+
+  container = { ... }: {
+    boot.isContainer = true;
+
+    # use networkd to obtain systemd network setup
+    networking.useNetworkd = true;
+
+    # systemd-nspawn expects /sbin/init
+    boot.loader.initScript.enable = true;
+
+    imports = [ ../modules/profiles/minimal.nix ];
+  };
+
+  containerSystem = (import ../lib/eval-config.nix {
+    modules = [ container ];
+  }).config.system.build.toplevel;
+
+  containerName = "container";
+
+in {
+  name = "systemd-machinectl";
+
+  machine = { lib, ... }: {
+    # use networkd to obtain systemd network setup
+    networking.useNetworkd = true;
+
+    # open DHCP server on interface to container
+    networking.firewall.trustedInterfaces = [ "ve-+" ];
+
+    # do not try to access cache.nixos.org
+    nix.binaryCaches = lib.mkForce [];
+
+    virtualisation.pathsInNixDB = [ containerSystem ];
+  };
+
+  testScript = ''
+    startAll;
+
+    $machine->waitForUnit("default.target");
+    $machine->succeed("mkdir -p ${containerRoot}");
+    $machine->succeed("${./nixos-install-simple} /var/lib/machines/${containerName} ${containerSystem}");
+
+    $machine->succeed("machinectl start ${containerName}");
+    $machine->waitUntilSucceeds("systemctl -M ${containerName} is-active default.target");
+    $machine->succeed("ping -n -c 1 ${containerName}");
+    $machine->succeed("machinectl stop ${containerName}");
+  '';
+})
