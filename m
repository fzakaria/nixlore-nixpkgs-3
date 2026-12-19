From: "Akshay Kakatkar" <me@kakatkarakshay.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/envfs: keep fallback-path stable across generations
Date: Sat, 19 Dec 2026 17:13:53 +0000
Message-ID: <604732.patch.b66cb1e2dc77@nixpkgs.nixlore.dev>
In-Reply-To: <604732@nixpkgs.nixlore.dev>
References: <604732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604732/commits/b66cb1e2dc7790c7a27f9b68064d957e823f3f2e
X-GitHub-Login: KakatkarAkshay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

envfs ignores remounts, so when a switch changes the fallback-path store
path the running daemon keeps the old one until reboot. Once that path is
garbage-collected, /bin/sh and /usr/bin/env lookups that rely on the
fallback fail.

Point the mount at /etc/envfs/fallback-path instead, which activation
repoints at the current generation and envfs resolves on every lookup.
---
 nixos/modules/tasks/filesystems/envfs.nix | 20 ++++++++++----------
 nixos/tests/envfs.nix                     |  8 ++++++++
 2 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
index 38311ff11a7b..c4f9e23e794d 100644
--- a/nixos/modules/tasks/filesystems/envfs.nix
+++ b/nixos/modules/tasks/filesystems/envfs.nix
@@ -11,17 +11,9 @@ let
     "/usr/bin" = {
       device = "none";
       fsType = "envfs";
+      # envfs ignores remounts, so this must not change between generations.
       options = [
-        "fallback-path=${
-          pkgs.runCommand "fallback-path" { } (
-            ''
-              mkdir -p $out
-              ln -s ${config.environment.usrbinenv} $out/env
-              ln -s ${config.environment.binsh} $out/sh
-            ''
-            + cfg.extraFallbackPathCommands
-          )
-        }"
+        "fallback-path=/etc/envfs/fallback-path"
         "nofail"
       ];
     };
@@ -56,6 +48,14 @@ in
   };
   config = lib.mkIf (cfg.enable) {
     environment.systemPackages = [ cfg.package ];
+    environment.etc."envfs/fallback-path".source = pkgs.runCommand "fallback-path" { } (
+      ''
+        mkdir -p $out
+        ln -s ${config.environment.usrbinenv} $out/env
+        ln -s ${config.environment.binsh} $out/sh
+      ''
+      + cfg.extraFallbackPathCommands
+    );
     # we also want these mounts in virtual machines.
     fileSystems = if config.virtualisation.qemu ? package then lib.mkVMOverride mounts else mounts;
 
diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index 6a8330302a36..d0915b96a74e 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -19,6 +19,9 @@ in
 
   nodes.machine = {
     services.envfs.enable = true;
+    specialisation.extraFallback.configuration.services.envfs.extraFallbackPathCommands = ''
+      ln -s ${pkgs.hello}/bin/hello $out/hello
+    '';
   };
 
   testScript = ''
@@ -56,6 +59,11 @@ in
         machine.succeed("test \"$(readlink /bin)\" = usr/bin")
         machine.succeed("PATH= /bin/sh --version")
 
+    with subtest("switching applies a new fallback path to the running mount"):
+        machine.fail("PATH= /usr/bin/hello")
+        machine.succeed("/run/current-system/specialisation/extraFallback/bin/switch-to-configuration test")
+        machine.succeed("PATH= /usr/bin/hello")
+
     with subtest("initrd migrates a /bin directory to a symlink"):
         machine.succeed("rm /bin && mkdir /bin")
         machine.shutdown()
