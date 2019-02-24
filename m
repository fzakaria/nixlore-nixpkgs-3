From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/btpd: convert test to python
Date: Sun, 24 Feb 2019 06:54:21 +0000
Message-ID: <56279.patch.69bc12925fab@nixpkgs.nixlore.dev>
In-Reply-To: <56279@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279/commits/69bc12925fab84a35f93dfe6fd2300283fc3017a
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/btpd.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/btpd.nix b/nixos/tests/btpd.nix
index cd1f748f418d..0340eb084061 100644
--- a/nixos/tests/btpd.nix
+++ b/nixos/tests/btpd.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ lib, ... }: {
+import ./make-test-python.nix ({ lib, ... }: {
   name = "btpd";
 
   meta.maintainers = with lib.maintainers; [ tadeokondrak ];
@@ -8,9 +8,9 @@ import ./make-test.nix ({ lib, ... }: {
   };
 
   testScript = ''
-    $machine->start;
-    $machine->waitForUnit("btpd.service");
-    $machine->waitForOpenPort("6681");
-    $machine->succeed("btcli -d /var/lib/btpd stat");
+    machine.start()
+    machine.wait_for_unit("btpd.service")
+    machine.wait_for_open_port("6681")
+    machine.succeed("btcli -d /var/lib/btpd stat")
   '';
 })
