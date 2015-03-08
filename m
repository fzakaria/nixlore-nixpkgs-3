From: =?utf-8?q?Johannes_F=C3=BCrmann?= <johannes@weltraumpflege.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Add vmtest for sudo.
Date: Sun, 08 Mar 2015 21:25:44 +0000
Message-ID: <6721.patch.7fc7437a1171@nixpkgs.nixlore.dev>
In-Reply-To: <6721@nixpkgs.nixlore.dev>
References: <6721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6721/commits/7fc7437a1171b0512705b911410b49ee44c2203f
X-GitHub-Login: waaaaargh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo is broken at the moment, complaining about the file
'/libexec/sudo/sudoers.so' not being owned by root (uid=0).
---
 nixos/release.nix    |  1 +
 nixos/tests/sudo.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 nixos/tests/sudo.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index cc451f7fe15b..e763a2676300 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -308,6 +308,7 @@ in rec {
   tests.quake3 = callTest tests/quake3.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.simple = callTest tests/simple.nix {};
+  tests.sudo = callTest tests/sudo.nix {};
   tests.tomcat = callTest tests/tomcat.nix {};
   tests.udisks2 = callTest tests/udisks2.nix {};
   tests.virtualbox = callTest tests/virtualbox.nix {};
diff --git a/nixos/tests/sudo.nix b/nixos/tests/sudo.nix
new file mode 100644
index 000000000000..0c38a223fc27
--- /dev/null
+++ b/nixos/tests/sudo.nix
@@ -0,0 +1,15 @@
+import ./make-test.nix {
+  name = "sudo";
+  nodes = {
+  machine = { pkgs, config, ... }:
+    {
+      security.sudo.enable = true;
+    };
+  };
+  testScript = ''
+    startAll;
+    $machine->waitForUnit("multi-user.target");
+    $machine->succeed("sudo echo foobar");
+    '';
+  }
+
