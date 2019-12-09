From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/slim: migrate to python
Date: Mon, 09 Dec 2019 18:38:41 +0000
Message-ID: <75389.patch.debc8b234b47@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389/commits/debc8b234b471fe9733a24975bbb1d60780d75ce
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slim.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
index 42c87dfa039d..e8dc3acf3ea4 100644
--- a/nixos/tests/slim.nix
+++ b/nixos/tests/slim.nix
@@ -1,8 +1,7 @@
-import ./make-test.nix ({ pkgs, ...} : {
+import ./make-test-python.nix ({ pkgs, ...} : {
   name = "slim";
-
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ aszlig ];
+    maintainers = [ oxij aszlig ];
   };
 
   machine = { pkgs, ... }: {
@@ -50,17 +49,17 @@ import ./make-test.nix ({ pkgs, ...} : {
   testScript = { nodes, ... }: let
     user = nodes.machine.config.users.users.alice;
   in ''
-    startAll;
-    $machine->waitForText(qr/Username:/);
-    $machine->sendChars("${user.name}\n");
-    $machine->waitForText(qr/Password:/);
-    $machine->sendChars("${user.password}\n");
+    start_all()
+    machine.wait_for_text("Username:")
+    machine.send_chars("${user.name}\n")
+    machine.wait_for_text("Password:")
+    machine.send_chars("${user.password}\n")
 
-    $machine->waitForFile('${user.home}/.Xauthority');
-    $machine->succeed('xauth merge ${user.home}/.Xauthority');
-    $machine->waitForWindow('^IceWM ');
+    machine.wait_for_file("${user.home}/.Xauthority")
+    machine.succeed("xauth merge ${user.home}/.Xauthority")
+    machine.wait_for_window("^IceWM ")
 
     # Make sure SLiM doesn't create a log file
-    $machine->fail('test -e /var/log/slim.log');
+    machine.fail("test -e /var/log/slim.log")
   '';
 })
