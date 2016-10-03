From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] dunst service: Add test
Date: Mon, 03 Oct 2016 04:10:22 +0000
Message-ID: <19183.patch.f111cb755160@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/f111cb755160631b84d5692798d46f8828f529a2
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dunst.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/tests/dunst.nix

diff --git a/nixos/tests/dunst.nix b/nixos/tests/dunst.nix
new file mode 100644
index 000000000000..0ad4ce70a72b
--- /dev/null
+++ b/nixos/tests/dunst.nix
@@ -0,0 +1,25 @@
+import ./make-test.nix (
+    { pkgs, ... } : {
+        name = "dunst";
+        meta = with pkgs.stdenv.lib.maintainers; {
+            maintainers = [ matthiasbeyer ];
+        };
+
+        nodes = {
+            dunst = { config, pkgs, ... }: {
+                services.xserver.enable = true;
+                services.dunst.enable   = true;
+                environment.systemPackages = [ pkgs.libnotify ];
+            };
+        };
+
+        testScript = ''
+            startAll;
+
+            $dunst->execute("echo Waiting for dunst now");
+            $dunst->waitForUnit("dunst.service");
+
+            $dunst->succeed("notify-send 'HelloWorld'");
+        '';
+    }
+)
