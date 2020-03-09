From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 09 Mar 2020 02:05:43 +0000
Message-ID: <82102.patch.f18456135d04@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102/commits/f18456135d048f1f0ec139cd6a30e393a0851719
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/oci-containers.nix | 34 +++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a46dd65eb491..89984f2ef27a 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -188,6 +188,36 @@ let
           '';
         };
 
+        requiresServices = mkOption {
+          type = with types; listOf str;
+          default = [];
+          description = ''
+            Define which other services this one depends on. They will be added to only Requires for the unit.
+          '';
+          example = literalExample ''
+            services.oci-containers = {
+              node1 = {
+                requiresServices = [ "ncsd.service" ];
+              }
+            }
+          '';
+        };
+
+        afterServices = mkOption {
+          type = with types; listOf str;
+          default = [];
+          description = ''
+            Define which other services this one will delay until they have started. They will be added to only the After for the unit.
+          '';
+          example = literalExample ''
+            services.oci-containers = {
+              node1 = {
+                afterServices = [ "ncsd.service" ];
+              }
+            }
+          '';
+        };
+
         extraOptions = mkOption {
           type = with types; listOf str;
           default = [];
@@ -212,8 +242,8 @@ let
     dependsOn = map (x: "${cfg.backend}-${x}.service") container.dependsOn;
   in {
     wantedBy = [] ++ optional (container.autoStart) "multi-user.target";
-    after = lib.optionals (cfg.backend == "docker") [ "docker.service" "docker.socket" ] ++ dependsOn;
-    requires = dependsOn;
+    after = lib.optionals (cfg.backend == "docker") [ "docker.service" "docker.socket" ] ++ dependsOn ++ container.afterServices;
+    requires = dependsOn ++ container.requiresServices;
     environment = proxy_env;
 
     path =
