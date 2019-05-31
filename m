From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nixos: Add test that demonstrates how to use nesting.clone
Date: Fri, 31 May 2019 12:49:11 +0000
Message-ID: <62304.patch.a48047a75504@nixpkgs.nixlore.dev>
In-Reply-To: <62304@nixpkgs.nixlore.dev>
References: <62304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62304/commits/a48047a755047b34471a740dffa07744221d63c2
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually very useful. Allows you to test switch-to-configuration

nesting.children is still currently still broken as it will throw
away 'too much' of the config, including the modules that make
nixos tests work in the first place. But that's something for
another time.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/nesting.nix   | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/nesting.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9bce49c9e302..10a381c2c8f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -161,6 +161,7 @@ in
   nat.standalone = handleTest ./nat.nix { withFirewall = false; };
   ndppd = handleTest ./ndppd.nix {};
   neo4j = handleTest ./neo4j.nix {};
+  nesting = handleTest ./nesting.nix {};
   netdata = handleTest ./netdata.nix {};
   networking.networkd = handleTest ./networking.nix { networkd = true; };
   networking.scripted = handleTest ./networking.nix { networkd = false; };
diff --git a/nixos/tests/nesting.nix b/nixos/tests/nesting.nix
new file mode 100644
index 000000000000..3be64d7a9b54
--- /dev/null
+++ b/nixos/tests/nesting.nix
@@ -0,0 +1,22 @@
+import ./make-test.nix {
+  name = "nesting";
+  machine = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.cowsay ];
+    nesting.clone = [
+      ({ pkgs, ... }: {
+        environment.systemPackages = [ pkgs.hello ];
+      })
+    ];
+  };
+  testScript = ''
+    $machine->waitForUnit("default.target");
+    $machine->succeed("cowsay hey");
+    $machine->fail("hello");
+
+    # Nested clones do inherit from parent
+    $machine->succeed("/run/current-system/fine-tune/child-1/bin/switch-to-configuration test");
+    $machine->succeed("cowsay hey");
+    $machine->succeed("hello");
+
+  '';
+}
