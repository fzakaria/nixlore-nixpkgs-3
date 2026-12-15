From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: added opencode tests
Date: Tue, 15 Dec 2026 20:18:18 +0000
Message-ID: <602935.patch.daaf01c413a2@nixpkgs.nixlore.dev>
In-Reply-To: <602935@nixpkgs.nixlore.dev>
References: <602935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602935/commits/daaf01c413a2b5efbe763ccf9d42c28f2cd929e6
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/opencode.nix  | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/opencode.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..b24085ef03ca 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1420,6 +1420,7 @@ in
     _module.args.opencloudPackage = pkgs.opencloud-production;
     _module.args.name = "opencloud-production";
   };
+  opencode = runTest ./opencode.nix;
   openldap = runTest ./openldap.nix;
   openresty = import ./openresty.nix { inherit lib runTest; };
   openresty-lua = runTest ./openresty-lua.nix;
diff --git a/nixos/tests/opencode.nix b/nixos/tests/opencode.nix
new file mode 100644
index 000000000000..5ea9c74e4025
--- /dev/null
+++ b/nixos/tests/opencode.nix
@@ -0,0 +1,34 @@
+{
+  name = "opencode";
+
+  nodes.machine = {
+    programs.opencode = {
+      enable = true;
+      settings = {
+        model = "anthropic/claude-sonnet-4-5";
+        update = "notify";
+        compaction = {
+          auto = true;
+        };
+      };
+    };
+  };
+
+  nodes.noSettings = {
+    programs.opencode.enable = true;
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.succeed("test -x /run/current-system/sw/bin/opencode")
+    machine.succeed("test -f /etc/opencode/opencode.json")
+    machine.succeed("grep -F 'anthropic/claude-sonnet-4-5' /etc/opencode/opencode.json")
+    machine.succeed("grep -F '\"update\"' /etc/opencode/opencode.json")
+    machine.succeed("grep -F '\"notify\"' /etc/opencode/opencode.json")
+    machine.succeed("grep -F '\"auto\"' /etc/opencode/opencode.json")
+
+    noSettings.succeed("test -x /run/current-system/sw/bin/opencode")
+    noSettings.succeed("test ! -e /etc/opencode/opencode.json")
+  '';
+}
