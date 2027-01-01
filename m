From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixos/grav: make the pre-start script run privileged
Date: Fri, 01 Jan 2027 09:52:04 +0000
Message-ID: <610097.patch.84d5b83fa668@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/84d5b83fa6680e120c7b2507184d3f572721596f
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to run successfully despite the additional hardening
given to phpfpm services.

(cherry picked from commit 0a85d4ee506a3a94930e6aee6ee7d633b0c93122)
---
 nixos/modules/services/web-apps/grav.nix | 63 +++++++++++++-----------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
index 671fd60737b0..204a05793bd3 100644
--- a/nixos/modules/services/web-apps/grav.nix
+++ b/nixos/modules/services/web-apps/grav.nix
@@ -286,36 +286,41 @@ in
           servedRoot
           systemSettingsYaml
         ];
-
         serviceConfig = {
-          ExecStartPre = pkgs.writeShellScript "grav-pre-start" ''
-            function setPermits() {
-              chmod -R o-rx "$1"
-              chown -R grav:grav "$1"
-            }
-
-            tmpDir=/var/tmp/grav
-            dataDir=/var/lib/grav
-
-            mkdir $tmpDir
-            setPermits $tmpDir
-
-            for path in config/site.yaml pages plugins themes; do
-              fullPath="$dataDir/user/$path"
-              if [[ ! -e $fullPath ]]; then
-                cp --reflink=auto --no-preserve=mode -r \
-                  ${cfg.package}/user/$path $fullPath
-              fi
-              setPermits $fullPath
-            done
-
-            systemConfigDir=$dataDir/system/config
-            if [[ ! -e $systemConfigDir/system.yaml ]]; then
-              cp --reflink=auto --no-preserve=mode -r \
-                ${cfg.package}/system/config/* $systemConfigDir/
-            fi
-            setPermits $systemConfigDir
-          '';
+          ExecStartPre =
+            let
+              # This pre-start script makes sure that the runtime directories
+              # expected by Grav are created and set up with the correct
+              # ownership and permissions.
+              #
+              # We run it with the "+" prefix to indicate that it should run
+              # with full privileges.
+              script = pkgs.writeShellScript "grav-pre-start" ''
+                function setPermits() {
+                  chmod -R o-rx "$1"
+                  chown -R grav:grav "$1"
+                }
+
+                dataDir=/var/lib/grav
+
+                for path in config/site.yaml pages plugins themes; do
+                  fullPath="$dataDir/user/$path"
+                  if [[ ! -e $fullPath ]]; then
+                    cp --reflink=auto --no-preserve=mode -r \
+                      ${cfg.package}/user/$path $fullPath
+                  fi
+                  setPermits $fullPath
+                done
+
+                systemConfigDir=$dataDir/system/config
+                if [[ ! -e $systemConfigDir/system.yaml ]]; then
+                  cp --reflink=auto --no-preserve=mode -r \
+                    ${cfg.package}/system/config/* $systemConfigDir/
+                fi
+                setPermits $systemConfigDir
+              '';
+            in
+            "+${script}";
         };
       };
     };
