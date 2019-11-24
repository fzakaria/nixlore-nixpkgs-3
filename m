From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.osquery: port to python
Date: Sun, 24 Nov 2019 19:49:51 +0000
Message-ID: <74073.patch.aa4fc3d8f89e@nixpkgs.nixlore.dev>
In-Reply-To: <74073@nixpkgs.nixlore.dev>
References: <74073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74073/commits/aa4fc3d8f89e63d1ea76acbde017db34e8f4464c
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/osquery.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
index d95871ffafc6..32065adc1117 100644
--- a/nixos/tests/osquery.nix
+++ b/nixos/tests/osquery.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, lib, ... }:
+import ./make-test-python.nix ({ pkgs, lib, ... }:
 
 with lib;
 
@@ -15,14 +15,14 @@ with lib;
   };
 
   testScript = ''
-    $machine->start;
-    $machine->waitForUnit("osqueryd.service");
+    machine.start()
+    machine.wait_for_unit("osqueryd.service")
 
-    $machine->succeed("echo 'SELECT address FROM etc_hosts LIMIT 1;' | osqueryi | grep '127.0.0.1'");
-    $machine->succeed(
+    machine.succeed("echo 'SELECT address FROM etc_hosts LIMIT 1;' | osqueryi | grep '127.0.0.1'")
+    machine.succeed(
       "echo 'SELECT value FROM osquery_flags WHERE name = \"logger_path\";' | osqueryi | grep /var/log/osquery/logs"
-    );
+    )
 
-    $machine->succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"pidfile\";' | osqueryi | grep /run/osqueryd.pid");
+    machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"pidfile\";' | osqueryi | grep /run/osqueryd.pid")
   '';
 })
