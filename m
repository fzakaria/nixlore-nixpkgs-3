From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fixup! nixos/docker-containers.nix: support images from derivation
Date: Thu, 23 Jan 2020 13:41:10 +0000
Message-ID: <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366/commits/0fa422068a46a9ed57f2ec782681f437cb3cabec
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index fa0a25d80c76..3a2eb97d1bf1 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -166,7 +166,7 @@ let
           example = "/var/lib/hello_world";
         };
 
-        containerDependencies = mkOption {
+        dependsOn = mkOption {
           type = with types; listOf str;
           default = [];
           description = ''
@@ -178,7 +178,7 @@ let
             services.docker-containers = {
               node1 = {};
               node2 = {
-                containerDependencies = [ "node1" ];
+                dependsOn = [ "node1" ];
               }
             }
           '';
@@ -196,7 +196,7 @@ let
     };
 
   mkService = name: container: let
-    mkAfter = map (x: "docker-${x}.service") container.containerDependencies;
+    mkAfter = map (x: "docker-${x}.service") container.dependsOn;
   in rec {
     wantedBy = [ "multi-user.target" ];
     after = [ "docker.service" "docker.socket" ] ++ mkAfter;
