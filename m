From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Thu, 12 Mar 2020 05:13:49 +0000
Message-ID: <82102.r373282866@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#pullrequestreview-373282866
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CMCDragonkai ,

We can add this.

```
git diff                                                                                                                                                                           /projects/github/nixpkgs_matrixai
diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 31d6b1ef745..59f32352da5 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -184,16 +184,31 @@ let
           '';
         };
 
-        dependsOnService = mkOption {
+        requiresServices = mkOption {
           type = with types; listOf str;
           default = [];
           description = ''
-            Define which other services this one depends on. They will be added to both After and Requires for the unit.
+            Define which other services this one depends on. They will be added to only Requires for the unit.
           '';
           example = literalExample ''
             services.docker-containers = {
               node1 = {
-                dependsOnService = [ "ncsd.service" ];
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
+            services.docker-containers = {
+              node1 = {
+                afterServices = [ "ncsd.service" ];
               }
             }
           '';
@@ -223,8 +238,8 @@ let
     mkAfter = map (x: "docker-${x}.service") container.dependsOn;
   in rec {
     wantedBy = [] ++ optional (container.autoStart) "multi-user.target";
-    after = [ "docker.service" "docker.socket" ] ++ mkAfter ++ container.dependsOnService;
-    requires = after;
+    after = [ "docker.service" "docker.socket" ] ++ mkAfter ++ container.afterServices;
+    requires = [ "docker.service" "docker.socket" ] ++ mkAfter ++ container.requiresServices;
     path = [ pkgs.docker ];
 
     preStart = ''

```
