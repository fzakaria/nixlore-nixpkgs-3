From: "Florian Pester" <florian.pester@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: add test for forked-daapd module
Date: Sun, 19 Apr 2020 11:46:54 +0000
Message-ID: <85550.patch.7eacbbf852fb@nixpkgs.nixlore.dev>
In-Reply-To: <85550@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550/commits/7eacbbf852fb58b153f719788047945a40180990
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix    |  1 +
 nixos/tests/forked-daapd.nix | 44 ++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/forked-daapd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3c10d6215186..0bf84ea00208 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -113,6 +113,7 @@ in
   flannel = handleTestOn ["x86_64-linux"] ./flannel.nix {};
   fluentd = handleTest ./fluentd.nix {};
   fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};
+  forked-daapd = handleTest ./forked-daapd.nix {};
   freeswitch = handleTest ./freeswitch.nix {};
   fsck = handleTest ./fsck.nix {};
   ft2-clone = handleTest ./ft2-clone.nix {};
diff --git a/nixos/tests/forked-daapd.nix b/nixos/tests/forked-daapd.nix
new file mode 100644
index 000000000000..6acc2d9a582e
--- /dev/null
+++ b/nixos/tests/forked-daapd.nix
@@ -0,0 +1,44 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  configDir = "/var/lib/forked-daapd";
+  port = 3689;
+in {
+  name = "forked-daapd";
+  meta = with pkgs.stdenv.lib; {
+    maintainers = with maintainers; [ flyfloh ];
+  };
+
+  nodes = {
+    forked_daapd =
+      { pkgs, ... }:
+      {
+        services.forked-daapd = {
+          enable = true;
+          libraryPaths = [ "/media/music" ];
+          home = configDir;
+          openFirewall = true;
+          config = {
+            general = {
+              loglevel = "debug";
+            };
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+    forked_daapd.wait_for_unit("forked-daapd.service")
+    with subtest("Check that the web interface can be reached"):
+        forked_daapd.wait_for_open_port(${toString port})
+        forked_daapd.succeed("curl --fail http://localhost:${toString port}/")
+    with subtest("Print log to ease debugging"):
+        output_log = forked_daapd.succeed("cat ${configDir}/forked-daapd.log")
+        print("\n### forked_daapd.log ###\n")
+        print(output_log + "\n")
+
+    with subtest("Check that no errors were logged"):
+        assert "ERROR" not in output_log
+  '';
+})
