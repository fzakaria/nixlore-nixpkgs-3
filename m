From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lirc: remove obsolete runtime directory ownership workaround
Date: Sun, 20 Dec 2026 11:04:40 +0000
Message-ID: <605025.patch.6d79cf386af5@nixpkgs.nixlore.dev>
In-Reply-To: <605025@nixpkgs.nixlore.dev>
References: <605025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605025/commits/6d79cf386af55aedf508b8f9f159c75583391594
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/lirc.nix | 12 +----
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/lirc.nix                     | 56 ++++++++++++++++++++++++
 3 files changed, 58 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/lirc.nix

diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
index 7c0ea64f29cf..738fcf23b3ca 100644
--- a/nixos/modules/services/hardware/lirc.nix
+++ b/nixos/modules/services/hardware/lirc.nix
@@ -75,19 +75,9 @@ in
             "lirc/lock"
           ];
 
-          # Service runtime directory and socket share same folder.
-          # Following hacks are necessary to get everything right:
-
-          # 1. prevent socket deletion during stop and restart
+          # Keep the socket in the shared runtime directory when lircd stops or restarts.
           RuntimeDirectoryPreserve = true;
 
-          # 2. fix runtime folder owner-ship, happens when socket activation
-          #    creates the folder
-          PermissionsStartOnly = true;
-          ExecStartPre = [
-            "${pkgs.coreutils}/bin/chown lirc /run/lirc/"
-          ];
-
           ExecStart = ''
             ${pkgs.lirc}/bin/lircd --nodaemon \
               ${lib.escapeShellArgs cfg.extraArguments} \
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7216c7e31aa2..a72cae5690f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1064,6 +1064,7 @@ in
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
   linux-builder-vz-store-gc = runTest ./linux-builder-vz-store-gc.nix;
+  lirc = runTest ./lirc.nix;
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
   litellm = runTest ./litellm.nix;
   litestream = runTest ./litestream.nix;
diff --git a/nixos/tests/lirc.nix b/nixos/tests/lirc.nix
new file mode 100644
index 000000000000..38d2534b2f15
--- /dev/null
+++ b/nixos/tests/lirc.nix
@@ -0,0 +1,56 @@
+{ ... }:
+
+{
+  name = "lirc";
+
+  nodes.machine = {
+    services.lirc = {
+      enable = true;
+      options = ''
+        [lircd]
+        driver = udp
+        device = 8765
+      '';
+      configs = [
+        ''
+          begin remote
+            name test
+            flags RAW_CODES
+            gap 100000
+            begin raw_codes
+              name KEY_POWER
+                9000 4500 560
+            end raw_codes
+          end remote
+        ''
+      ];
+    };
+
+    systemd.services.lircd.serviceConfig = {
+      CapabilityBoundingSet = "";
+      SystemCallFilter = [
+        "@system-service"
+        "~@chown"
+      ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("lircd.socket")
+    machine.fail("systemctl is-active lircd.service")
+    socket = "/run/lirc/lircd"
+    assert machine.succeed(f"stat -c '%U:%G %a' {socket}").strip() == "lirc:lirc 660"
+    socket_inode = machine.succeed(f"stat -c %i {socket}")
+
+    # Query the daemon through the socket to trigger activation.
+    query = f'irsend -d {socket} LIST test "" 2>&1'
+    assert "KEY_POWER" in machine.succeed(query)
+    machine.wait_for_unit("lircd.service")
+    for directory in ["/run/lirc", "/run/lirc/lock"]:
+        assert machine.succeed(f"stat -c '%U:%G' {directory}").strip() == "lirc:lirc"
+
+    machine.succeed("systemctl restart lircd.service")
+    assert machine.succeed(f"stat -c %i {socket}") == socket_inode
+    assert "KEY_POWER" in machine.succeed(query)
+  '';
+}
