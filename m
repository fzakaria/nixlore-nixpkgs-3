From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/rayfish: init
Date: Sun, 13 Dec 2026 11:38:16 +0000
Message-ID: <601808.patch.4908a5b3f541@nixpkgs.nixlore.dev>
In-Reply-To: <601808@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808/commits/4908a5b3f541d4e36abadeaaaf57da676cc4b8ad
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/rayfish.nix   | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/rayfish.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..6e84ded695a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1624,6 +1624,7 @@ in
   rasdaemon = runTest ./rasdaemon.nix;
   rathole = runTest ./rathole.nix;
   rauc = runTest ./rauc.nix;
+  rayfish = runTest ./rayfish.nix;
   reaction = import ./reaction {
     inherit lib runTest;
   };
diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
new file mode 100644
index 000000000000..8cb9c061d984
--- /dev/null
+++ b/nixos/tests/rayfish.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "rayfish";
+  meta.maintainers = with lib.maintainers; [ malix ];
+
+  nodes.machine = {
+    services.rayfish = {
+      enable = true;
+      openFirewall = true;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("rayfish.service")
+
+    with subtest("CLI is installed and runnable"):
+      machine.succeed("ray --version")
+
+    with subtest("rayfish system group exists"):
+      machine.succeed("getent group rayfish")
+
+    with subtest("daemon stops cleanly with ExecStopPost cleanup"):
+      machine.succeed("systemctl stop rayfish.service")
+      machine.succeed("test \"$(systemctl is-failed rayfish.service || true)\" != failed")
+  '';
+}
