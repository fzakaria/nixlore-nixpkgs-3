From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stanchion: added test
Date: Thu, 23 Feb 2017 13:36:12 +0000
Message-ID: <23103.patch.63716736581a@nixpkgs.nixlore.dev>
In-Reply-To: <23103@nixpkgs.nixlore.dev>
References: <23103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23103/commits/63716736581a93148e39c92608614fe7148064e9
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/stanchion.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 nixos/tests/stanchion.nix

diff --git a/nixos/tests/stanchion.nix b/nixos/tests/stanchion.nix
new file mode 100644
index 000000000000..0319f70fd6b1
--- /dev/null
+++ b/nixos/tests/stanchion.nix
@@ -0,0 +1,29 @@
+import ./make-test.nix {
+  name = "stanchion";
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.riak.enable = true;
+        services.riak.package = pkgs.riak;
+
+        services.stanchion.enable = true;
+        services.stanchion.riakHost = "127.0.0.1:8087";
+        services.stanchion.listener = "127.0.0.1:8085";
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("riak");
+    $master->sleep(20); # Hopefully this is long enough!!
+
+    $master->waitForUnit("stanchion");
+    $master->sleep(20);
+
+    $master->succeed("stanchion ping 2>&1");
+  '';
+}
