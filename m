From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use EnvironmentFile instead of Environment in systemd units. Closes #22829.
Date: Wed, 01 Mar 2017 15:45:14 +0000
Message-ID: <23337.patch.cad534977a58@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337/commits/cad534977a586a4aec69a52dc9e5e6ae52b34600
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix         | 18 +++++++----
 .../systemd-spill-to-environmentfile.nix      | 30 +++++++++++++++++++
 2 files changed, 42 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/systemd-spill-to-environmentfile.nix

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 18ee2ef1b8f5..a581e153847c 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -318,12 +318,18 @@ let
         ''
           [Service]
           ${let env = cfg.globalEnvironment // def.environment;
-            in concatMapStrings (n:
-              let s = optionalString (env."${n}" != null)
-                "Environment=${builtins.toJSON "${n}=${env.${n}}"}\n";
-              # systemd max line length is now 1MiB
-              # https://github.com/systemd/systemd/commit/e6dde451a51dc5aaa7f4d98d39b8fe735f73d2af
-              in if stringLength s >= 1048576 then throw "The value of the environment variable ‘${n}’ in systemd service ‘${name}.service’ is too long." else s) (attrNames env)}
+                # @ not allowed in writeText name
+                safeName = builtins.replaceStrings [ "@" ]  [ "_" ] name;
+                # NB that we use toJSON for correct escaping
+                # The systemd escaping rules might not be exactly the same
+                # but this is close enough.
+                envFileData = lib.concatStrings (lib.mapAttrsToList (key: value: "${key}=${builtins.toJSON value}\n") env);
+                envFile = pkgs.writeText "${safeName}-environment" envFileData;
+                envInline = lib.mapAttrsToList (key: value: "Environment=${builtins.toJSON "${key}=${value}"}\n") env;
+                tooLong = lib.any (s: stringLength s >= 2048) envInline;
+            in if tooLong
+               then "EnvironmentFile=${envFile}"
+               else lib.concatStrings envInline}
           ${if def.reloadIfChanged then ''
             X-ReloadIfChanged=true
           '' else if !def.restartIfChanged then ''
diff --git a/nixos/tests/systemd-spill-to-environmentfile.nix b/nixos/tests/systemd-spill-to-environmentfile.nix
new file mode 100644
index 000000000000..798773e30f92
--- /dev/null
+++ b/nixos/tests/systemd-spill-to-environmentfile.nix
@@ -0,0 +1,30 @@
+# Test that long environment variables spill over into an
+# EnvironmentFile.
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "systemd-spill-to-environmentfile";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ teh ];
+  };
+
+  machine = { config, pkgs, lib, ... }: {
+    imports = [ ../modules/profiles/minimal.nix ];
+    systemd.services.long-env-unit = {
+      wantedBy = [ "multi-user.target" ];
+      script = "true";
+      serviceConfig.Type = "oneshot";
+      serviceConfig.RemainAfterExit = true;
+      environment = {
+        SHORTVAR = "shortvar";
+        # exacly 1 MiB long
+        LONGVAR = lib.concatStrings (builtins.map (x: "longvar.") (lib.range 1 256));
+      };
+    };
+  };
+
+  testScript =
+    ''
+      startAll;
+      $machine->waitForUnit("long-env-unit.service");
+      $machine->shutdown;
+    '';
+})
