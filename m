From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.pantheon: port to python
Date: Sat, 09 Nov 2019 22:03:08 +0000
Message-ID: <73140.patch.e15c4e48a217@nixpkgs.nixlore.dev>
In-Reply-To: <73140@nixpkgs.nixlore.dev>
References: <73140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73140/commits/e15c4e48a217544b7e543d2f9bb5f49ec71723b5
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pantheon.nix | 57 ++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 699634134842..398d7c8e7315 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -1,9 +1,10 @@
-import ./make-test.nix ({ pkgs, ...} :
+import ./make-test-python.nix ({ pkgs, ...} :
 
 {
   name = "pantheon";
+
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ worldofpeace ];
+    maintainers = pkgs.pantheon.maintainers;
   };
 
   machine = { ... }:
@@ -23,35 +24,35 @@ import ./make-test.nix ({ pkgs, ...} :
     user = nodes.machine.config.users.users.alice;
   in ''
     # Wait for display manager to start
-    $machine->waitForUnit("display-manager.service");
+    machine.wait_for_unit("display-manager.service")
 
     # Test we can see username in elementary-greeter
-    $machine->waitForText(qr/${user.description}/);
-    $machine->screenshot("elementary_greeter_lightdm");
-
-    # Log in
-    $machine->sendChars("${user.password}\n");
-    $machine->waitForUnit("default.target","alice");
-    $machine->waitForFile("${user.home}/.Xauthority");
-    $machine->succeed("xauth merge ${user.home}/.Xauthority");
-
-    # Check if "pantheon-shell" components actually start
-    $machine->waitUntilSucceeds("pgrep gala");
-    $machine->waitForWindow(qr/gala/);
-    $machine->waitUntilSucceeds("pgrep wingpanel");
-    $machine->waitForWindow("wingpanel");
-    $machine->waitUntilSucceeds("pgrep plank");
-    $machine->waitForWindow(qr/plank/);
-
-    # Check that logging in has given the user ownership of devices.
-    $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
+    machine.wait_for_text("${user.description}")
+    machine.screenshot("elementary_greeter_lightdm")
+
+    # Log in with elementary-greeter
+    machine.send_chars("${user.password}\n")
+    machine.wait_for_unit("default.target", "${user.name}")
+    machine_wait_for_x()
+    machine.wait_for_file("${user.home}/.Xauthority")
+    machine.succeed("xauth merge ${user.home}/.Xauthority")
+
+    # Check that logging in has given the user ownership of devices
+    machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
+
+    # TODO: DBus API could eliminate this?
+    # Check if pantheon-shell components actually start
+    machine.wait_until_succeeds("pgrep gala")
+    machine.wait_for_window("gala")
+    machine.wait_until_succeeds("pgrep wingpanel")
+    machine.wait_for_window("wingpanel")
+    machine.wait_until_succeeds("pgrep plank")
+    machine.wait_for_window("plank")
 
     # Open elementary terminal
-    $machine->execute("su - alice -c 'DISPLAY=:0.0 io.elementary.terminal &'");
-    $machine->waitForWindow(qr/io.elementary.terminal/);
-
-    # Take a screenshot of the desktop
-    $machine->sleep(20);
-    $machine->screenshot("screen");
+    machine.execute("su - ${user.name} -c 'DISPLAY=:0 io.elementary.terminal &'")
+    machine.wait_for_window("io.elementary.terminal")
+    machine.sleep(20)
+    machine.screenshot("screen")
   '';
 })
