From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/synapse-bt: add test
Date: Sat, 29 Jun 2019 08:06:29 +0000
Message-ID: <63916.patch.bdc195e90267@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916/commits/bdc195e902676a94d2b513f89af96e600ddf99ea
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/synapse-bt.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 nixos/tests/synapse-bt.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 444580bc0bed..d5bdbad1a892 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -370,6 +370,7 @@ in
   sudo = handleTest ./sudo.nix {};
   switchTest = handleTest ./switch-test.nix {};
   sympa = handleTest ./sympa.nix {};
+  synapse-bt = handleTest ./synapse-bt.nix {};
   syncthing = handleTest ./syncthing.nix {};
   syncthing-init = handleTest ./syncthing-init.nix {};
   syncthing-relay = handleTest ./syncthing-relay.nix {};
diff --git a/nixos/tests/synapse-bt.nix b/nixos/tests/synapse-bt.nix
new file mode 100644
index 000000000000..13804dee32f9
--- /dev/null
+++ b/nixos/tests/synapse-bt.nix
@@ -0,0 +1,16 @@
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "synapse-bt";
+
+  meta.maintainers = with lib.maintainers; [ tadeokondrak ];
+
+  machine = { ... }: {
+    services.synapse-bt.enable = true;
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("synapse-bt.service")
+    machine.wait_for_open_port("8412")
+    machine.succeed("sycli list")
+  '';
+})
