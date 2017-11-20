From: "Kjetil Orbekk" <kjetil.orbekk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/shiny-server: add test for the shiny module
Date: Mon, 20 Nov 2017 20:13:07 +0000
Message-ID: <31872.patch.c86ad03a91b4@nixpkgs.nixlore.dev>
In-Reply-To: <31872@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872/commits/c86ad03a91b4eaca9ac12e18d317c97549f5cc41
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix            |  1 +
 nixos/tests/shiny-server.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/shiny-server.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index 84e39cd91dc4..3759d8e05b24 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -328,6 +328,7 @@ in rec {
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.samba = callTest tests/samba.nix {};
   tests.sddm = callSubTests tests/sddm.nix {};
+  tests.shiny-server = callTest tests/shiny-server.nix {};
   tests.simple = callTest tests/simple.nix {};
   tests.slim = callTest tests/slim.nix {};
   tests.smokeping = callTest tests/smokeping.nix {};
diff --git a/nixos/tests/shiny-server.nix b/nixos/tests/shiny-server.nix
new file mode 100644
index 000000000000..f3b90869095a
--- /dev/null
+++ b/nixos/tests/shiny-server.nix
@@ -0,0 +1,22 @@
+# verifies:
+#   1. shiny-server is brought up and responds to requests
+
+import ./make-test.nix ({pkgs, ...} : {
+  name = "shiny-server";
+  meta = {
+    maintainers = with pkgs.stdenv.lib.maintainers; [ orbekk ];
+  };
+
+  machine =
+    { config, pkgs, lib, ... }:
+    {
+      services.shiny-server.enable = true;
+      services.shiny-server.port = 8080;
+    };
+
+  testScript = ''
+    $machine->waitForUnit("shiny-server.service");
+    $machine->waitForOpenPort(8080);
+    $machine->waitUntilSucceeds("curl http://localhost:8080/");
+  '';
+})
