From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests: add test for containers.<name>.networkNamespace
Date: Fri, 18 Oct 2019 10:46:13 +0000
Message-ID: <71328.patch.2ea771c1d4e5@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328/commits/2ea771c1d4e54b396abbc0971829cc44a345d100
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-network-namespace.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 nixos/tests/containers-network-namespace.nix

diff --git a/nixos/tests/containers-network-namespace.nix b/nixos/tests/containers-network-namespace.nix
new file mode 100644
index 000000000000..5429c483a397
--- /dev/null
+++ b/nixos/tests/containers-network-namespace.nix
@@ -0,0 +1,47 @@
+import ./make-test-python.nix {
+
+  machine = {
+    networking.namespaces = [ "alice" "bob" ];
+
+    containers.alice = {
+      autoStart = true;
+      networkNamespace = "alice";
+      config = { };
+    };
+
+    containers.bob = {
+      autoStart = true;
+      networkNamespace = "bob";
+      config = { };
+    };
+  };
+
+  testScript =
+    ''
+      import json
+
+
+      def link_exists(name, links):
+          return len([link for link in json.loads(links) if link["ifname"] == name]) == 1
+
+
+      machine.wait_for_unit("default.target")
+
+
+      with subtest("namespaces created"):
+          assert "alice" in machine.succeed("ip netns"), "alice: missing network namespace"
+          assert "bob" in machine.succeed("ip netns"), "bob: missing network namespace"
+
+
+      with subtest("alice is created in the correct netns"):
+          machine.succeed("ip -n alice link add alice_nic type dummy")
+          links = machine.succeed("nixos-container run alice -- ip -j link")
+          assert link_exists("alice_nic", links)
+
+
+      with subtest("bob is created in the correct netns"):
+          machine.succeed("ip -n bob link add bob_nic type dummy")
+          links = machine.succeed("nixos-container run bob -- ip -j link")
+          assert link_exists("bob_nic", links)
+    '';
+}
