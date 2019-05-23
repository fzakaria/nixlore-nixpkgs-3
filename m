From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/80] Add softRequires feature to runit
Date: Thu, 23 May 2019 20:54:55 +0000
Message-ID: <61972.patch.afdbd16446ac@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/afdbd16446acc8c5a247a40633b336b6d8ffc21e
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit-lib.nix | 28 +++++++++++++++++++++----
 nixos/modules/system/boot/runit.nix     |  1 +
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/runit-lib.nix b/nixos/modules/system/boot/runit-lib.nix
index f6b3b43d1487..4df856e41b12 100644
--- a/nixos/modules/system/boot/runit-lib.nix
+++ b/nixos/modules/system/boot/runit-lib.nix
@@ -93,9 +93,21 @@ let bin = lib.getBin runit;
       };
     };
 
-    waitForDependencies = timeout: deps: ''
-       ${optionalString (builtins.length deps > 0)
-          "${bin}/bin/sv -w ${builtins.toString timeout} start ${concatStringsSep " " (map (dep: "/run/current-services/${dep}") deps)}"}
+    waitForSoftDep = dep: ''
+    if [ -d "/run/current-services/${dep}" ]; then
+      deps+=" /run/current-services/${dep}"
+    fi
+    '';
+
+    waitForDependencies = timeout: deps: softDeps: ''
+       deps="${concatStringsSep " " (map (dep: "/run/current-services/${dep}") deps)}"
+       ${concatStringsSep "\n" (map waitForSoftDep softDeps)}
+       ${optionalString (builtins.length softDeps > 0 && builtins.length deps == 0)
+         "if [ ! -z \"$deps\" ]; then"}
+       ${optionalString (builtins.length deps > 0 || builtins.length softDeps > 0)
+          "${bin}/bin/sv -w ${builtins.toString timeout} start $deps"}
+       ${optionalString (builtins.length softDeps > 0 && builtins.length deps == 0)
+         "fi"}
      '';
 
     mkScript = script: ''
@@ -184,6 +196,14 @@ in {
         '';
       };
 
+      softRequires = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = ''
+          Units that should be started before we start, if they exist
+        '';
+      };
+
       nice = mkOption {
         default = null;
 	type = types.nullOr types.int;
@@ -321,7 +341,7 @@ in {
       runScript = mkDefault ''
         #!${pkgs.runtimeShell} -e
 
-        ${waitForDependencies config.waitTime config.requires}
+        ${waitForDependencies config.waitTime config.requires config.softRequires}
         >&2 echo "[ init ] starting ${config.name}"
 
         ${lib.optionalString config.oneshot ''
diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index eb8e644268c5..b4861cafb298 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -149,6 +149,7 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
         '';
         requires = map (i: "network-link-${i.name}")
           (attrValues config.networking.interfaces);
+        softRequires = [ "firewall" ];
       };
       runit.services.network-online = {
         oneshot = true;
