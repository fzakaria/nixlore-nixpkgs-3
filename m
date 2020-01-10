From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: show warning when nixpkgs is no longer considered supported
Date: Fri, 10 Jan 2020 13:07:15 +0000
Message-ID: <77434.patch.20dbd7e12737@nixpkgs.nixlore.dev>
In-Reply-To: <77434@nixpkgs.nixlore.dev>
References: <77434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77434/commits/20dbd7e127373c76a8df06091850ada24906ab0f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maxtime.nix           |  2 ++
 pkgs/top-level/config.nix | 24 ++++++++++++++----------
 2 files changed, 16 insertions(+), 10 deletions(-)
 create mode 100644 lib/maxtime.nix

diff --git a/lib/maxtime.nix b/lib/maxtime.nix
new file mode 100644
index 000000000000..ecd696bdc253
--- /dev/null
+++ b/lib/maxtime.nix
@@ -0,0 +1,2 @@
+# Expose the maximum timestamp for which this Nixpkgs release is supported
+1585692000  # date --date=2020-04-01 +%s
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 7a5b4bdd1798..d985fbb4c8a6 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -1,11 +1,9 @@
 # This file defines the structure of the `config` nixpkgs option.
-
 { lib, ... }:
 
 with lib;
 
 let
-
   mkMassRebuild = args: mkOption (builtins.removeAttrs args [ "feature" ] // {
     type = args.type or (types.uniq types.bool);
     default = args.default or false;
@@ -16,26 +14,32 @@ let
     '';
   });
 
-  options = {
-
-    /* Internal stuff */
+  supportedTime = import ../../lib/maxtime.nix;
+in
 
+{
+  options = {
     warnings = mkOption {
       type = types.listOf types.str;
       default = [];
       internal = true;
     };
 
-    /* Config options */
-
     doCheckByDefault = mkMassRebuild {
       feature = "run <literal>checkPhase</literal> by default";
     };
-
   };
 
-in {
+  config = {
+    warnings = [
+      (mkIf (builtins ? currentTime && builtins.currentTime > supportedTime) ''
 
-  inherit options;
+        This version of Nixpkgs is no longer supported, please upgrade.
 
+        Backporting of security fixes ended ${toString ((builtins.currentTime - supportedTime) / 86400)} days ago, this means all packages
+        should be considered as potentially vulnerable and insecure. Even if they
+        are not marked explicitly with knownVulnerabilities.
+        '')
+    ];
+  };
 }
