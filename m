From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tests/unpackerr: clean up
Date: Sun, 01 Nov 2026 09:01:26 +0000
Message-ID: <581672.patch.8be502359da5@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/8be502359da54b1d46e2b342a56a6d1d68686ae8
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/tests/unpackerr.nix | 57 ++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/unpackerr.nix b/nixos/tests/unpackerr.nix
index 6e25ce1fb9dc..8f631d4a30b9 100644
--- a/nixos/tests/unpackerr.nix
+++ b/nixos/tests/unpackerr.nix
@@ -1,42 +1,37 @@
-{ lib, ... }:
-
-{
+{ hostPkgs, lib, ... }: {
   name = "unpackerr";
   meta.maintainers = with lib.maintainers; [
     connor-grady
     Wekuz
   ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = with pkgs; [ zip ];
-
-      systemd.tmpfiles.settings."10-unpackerr"."/srv/unpackerr".d = {
-        mode = "0775";
-        user = "unpackerr";
-        group = "users";
-      };
+  nodes.machine = {
+    systemd.tmpfiles.settings.unpackerr."/srv/unpackerr".d.user = "unpackerr";
 
-      services.unpackerr = {
-        enable = true;
-        group = "users";
-        settings = {
-          start_delay = "15s";
-          folder = [
-            {
-              path = "/srv/unpackerr";
-            }
-          ];
-        };
+    services.unpackerr = {
+      enable = true;
+      settings = {
+        start_delay = "15s";
+        folder.downloads.path = "/srv/unpackerr";
       };
     };
+  };
+
+  testScript =
+    let
+      archive = hostPkgs.runCommand "unpackerr-test.zip" { nativeBuildInputs = [ hostPkgs.zip ]; } ''
+        echo unpackerr-test > file.txt
+        zip -b "$TMPDIR" "$out" file.txt
+      '';
+    in
+    ''
+      with subtest("Unpackerr watches the configured folder"):
+        machine.wait_for_unit("unpackerr.service")
+        machine.wait_until_succeeds("journalctl --unit unpackerr.service --invocation 0 --grep 'Watching \\(fsnotify\\): /srv/unpackerr$'")
 
-  testScript = ''
-    machine.wait_for_unit("unpackerr.service")
-    machine.wait_until_succeeds("journalctl -u unpackerr.service --grep '\\[Folder\\] Watching \\(fsnotify\\)'", timeout=60)
-    machine.succeed("echo unpackerr-test > /tmp/file.txt && cd /tmp && zip /srv/unpackerr/test.zip ./file.txt && rm ./file.txt")
-    machine.wait_until_succeeds("[[ -d /srv/unpackerr/test ]]", timeout=120)
-    machine.succeed("""[[ 'unpackerr-test' == "$(< /srv/unpackerr/test/file.txt)" ]]""")
-  '';
+      with subtest("Unpackerr extracts an archive added to the folder"):
+        machine.succeed("cp ${archive} /srv/unpackerr/test.zip")
+        machine.wait_for_file("/srv/unpackerr/test/file.txt")
+        assert machine.succeed("cat /srv/unpackerr/test/file.txt") == "unpackerr-test\n"
+    '';
 }
