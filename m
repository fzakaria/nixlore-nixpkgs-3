From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/resilio: add a test for Resilio Sync
Date: Mon, 10 Jun 2019 13:18:52 +0000
Message-ID: <62948.patch.2b7cb30651f7@nixpkgs.nixlore.dev>
In-Reply-To: <62948@nixpkgs.nixlore.dev>
References: <62948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62948/commits/2b7cb30651f76648bb3ab2a99591a0635fa30350
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test verifies that Resilio Sync is running and that the
authentication credentials specified in the configuration work.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/resilio.nix   | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/resilio.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 30229a3a5b2f..3a611df37564 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -267,6 +267,7 @@ in
   radicale = handleTest ./radicale.nix {};
   redis = handleTest ./redis.nix {};
   redmine = handleTest ./redmine.nix {};
+  resilio = handleTest ./resilio.nix {};
   restic = handleTest ./restic.nix {};
   roundcube = handleTest ./roundcube.nix {};
   rspamd = handleTest ./rspamd.nix {};
diff --git a/nixos/tests/resilio.nix b/nixos/tests/resilio.nix
new file mode 100644
index 000000000000..0bb52a77fa33
--- /dev/null
+++ b/nixos/tests/resilio.nix
@@ -0,0 +1,32 @@
+import ./make-test-python.nix ({ pkgs, lib, ...}:
+let
+  user = "admin";
+  password = "password";
+  port = 10000;
+in with lib; {
+  name = "resilio";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ danieldk ];
+  };
+
+  nodes = {
+    resilio = { config, pkgs, ... }: {
+      services.resilio = {
+        enable = true;
+        enableWebUI = true;
+        deviceName = "nixos-test";
+        directoryRoot = "/tmp/resilio";
+        httpListenPort = port;
+        httpLogin = user;
+        httpPass = password;
+      };
+    };
+  };
+
+  testScript = ''
+    resilio.wait_for_unit("resilio")
+    resilio.wait_for_open_port(${toString port})
+    resilio.succeed("curl -i 'http://localhost:${toString port}/' | grep -q 'Location: /gui/'")
+    resilio.succeed("curl --fail --user '${user}:${password}' http://localhost:${toString port}/gui/")
+  '';
+})
