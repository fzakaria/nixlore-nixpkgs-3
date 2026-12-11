From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/bootvine: add a machine that draws bootvine in kmscon
Date: Fri, 11 Dec 2026 19:36:19 +0000
Message-ID: <600978.patch.536a39cf9856@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/536a39cf985688b47775309f1fac38744afa887d
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bootvine.nix | 110 ++++++++++++++++++++++++++++++---------
 1 file changed, 84 insertions(+), 26 deletions(-)

diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
index 63a8f940e393..f424a6ee8644 100644
--- a/nixos/tests/bootvine.nix
+++ b/nixos/tests/bootvine.nix
@@ -1,13 +1,6 @@
 { lib, ... }:
-{
-  name = "bootvine";
-
-  meta.maintainers = with lib.maintainers; [
-    tfc
-    wvhulle
-  ];
-
-  nodes.machine = {
+let
+  heldBootMachine = {
     testing.initrdBackdoor = true;
 
     # Hold the initrd and stage 2 up until test script can look at it
@@ -38,21 +31,69 @@
       };
     };
   };
+in
+{
+  name = "bootvine";
+
+  meta.maintainers = with lib.maintainers; [
+    tfc
+    wvhulle
+  ];
+
+  nodes = {
+    machine = heldBootMachine;
+
+    kmscon =
+      { pkgs, ... }:
+      {
+        imports = [ heldBootMachine ];
+
+        virtualisation.qemu.options = [
+          "-vga none"
+          "-device virtio-vga"
+        ];
+
+        services.bootvine.kmscon.enable = true;
+        services.kmscon.config.font-name = "Hack Nerd Font Mono";
+        fonts.packages = [ pkgs.nerd-fonts.hack ];
+      };
+  };
 
   testScript = /* python */ ''
-    def foreground_terminal():
-        return machine.succeed("cat /sys/class/tty/tty0/active").strip()
+    def foreground_terminal(node):
+        return node.succeed("cat /sys/class/tty/tty0/active").strip()
+
+    def main_process_name(node, unit):
+        status, name = node.execute(
+            f"cat /proc/$(systemctl show --property MainPID --value {unit})/comm"
+        )
+        return name.strip() if status == 0 else ""
 
-    def config_file():
-        return machine.succeed("cat /etc/bootvine.toml")
+    def kmscon_loaded_fonts(node):
+        status, loaded_fonts = node.execute("journalctl -b -o cat --grep 'font_freetype: Using'")
+        return loaded_fonts if status == 0 else ""
+
+    def config_file(node):
+        return node.succeed("cat /etc/bootvine.toml")
+
+    def hand_over_in_stage2(node):
+        node.succeed("touch /run/release-stage2")
+        node.wait_for_unit("multi-user.target")
+        t.assertIn("running-marker = 11", config_file(node))
+        node.wait_until_fails("systemctl is-active bootvine.service", timeout=60)
+        journal = node.succeed("journalctl -b -u bootvine -o cat")
+        t.assertIn("handing the console over", journal)
+        t.assertNotIn("ignoring", journal, "bootvine rejected its configuration")
+        t.assertNotEqual(foreground_terminal(node), "tty12", "bootvine kept the console")
+        node.wait_until_tty_matches("1", "login: ")
 
     machine.start()
 
     with subtest("bootvine draws the boot tree in the initrd"):
         machine.wait_for_unit("bootvine.service")
-        t.assertIn("running-marker = 11", config_file())
+        t.assertIn("running-marker = 11", config_file(machine))
         # The initrd has no grep, so compare in Python.
-        retry(lambda _: foreground_terminal() == "tty12", timeout_seconds=30)
+        retry(lambda _: foreground_terminal(machine) == "tty12", timeout_seconds=30)
         retry(lambda _: "Initrd" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
         machine.screenshot("1-initrd")
 
@@ -61,24 +102,41 @@
 
     with subtest("bootvine keeps drawing in stage 2"):
         retry(lambda _: "hold-stage2" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
-        t.assertEqual(foreground_terminal(), "tty12")
+        t.assertEqual(foreground_terminal(machine), "tty12")
         machine.screenshot("2-stage2")
 
-    machine.succeed("touch /run/release-stage2")
-
     with subtest("bootvine hands the console over in stage 2"):
-        machine.wait_for_unit("multi-user.target")
-        t.assertIn("running-marker = 11", config_file())
-        machine.wait_until_fails("systemctl is-active bootvine.service", timeout=60)
-        journal = machine.succeed("journalctl -b -u bootvine -o cat")
-        t.assertIn("handing the console over", journal)
-        t.assertNotIn("ignoring", journal, "bootvine rejected its configuration")
-        t.assertNotEqual(foreground_terminal(), "tty12", "bootvine kept the console")
-        machine.wait_until_tty_matches("1", "login: ")
+        hand_over_in_stage2(machine)
         machine.screenshot("3-handed-over")
 
     with subtest("bootvine is set up for shutdown"):
         wants = machine.succeed("systemctl show -p Wants --value shutdown.target")
         t.assertIn("bootvine-shutdown.service", wants)
+
+    machine.shutdown()
+    kmscon.start()
+
+    with subtest("kmscon draws bootvine in a Nerd Font in the initrd"):
+        retry(lambda _: main_process_name(kmscon, "bootvine") == "kmscon", timeout_seconds=60)
+        t.assertIn("running-marker = 11", config_file(kmscon))
+        retry(lambda _: foreground_terminal(kmscon) == "tty12", timeout_seconds=30)
+        glyphs = kmscon.succeed("journalctl -b -o verbose -u bootvine --grep 'picked glyphs'")
+        t.assertIn("TIER=NerdFont", glyphs, "bootvine found no Nerd Font icons in the initrd")
+        retry(lambda _: kmscon_loaded_fonts(kmscon) != "", timeout_seconds=30)
+        loaded_fonts = kmscon_loaded_fonts(kmscon)
+        t.assertIn("[Hack Nerd Font Mono Regular]", loaded_fonts)
+        t.assertIn("[Hack Nerd Font Mono Bold]", loaded_fonts)
+        kmscon.screenshot("4-kmscon-initrd")
+
+    kmscon.succeed("touch /run/release-initrd")
+    kmscon.switch_root()
+
+    with subtest("kmscon keeps drawing bootvine in stage 2"):
+        retry(lambda _: main_process_name(kmscon, "bootvine") == "kmscon", timeout_seconds=30)
+        t.assertEqual(foreground_terminal(kmscon), "tty12")
+        kmscon.screenshot("5-kmscon-stage2")
+
+    with subtest("bootvine in kmscon hands the console over in stage 2"):
+        hand_over_in_stage2(kmscon)
   '';
 }
