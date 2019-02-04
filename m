From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] PR feedback round 1
Date: Mon, 04 Feb 2019 08:41:49 +0000
Message-ID: <55179.patch.d43974bf897e@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/d43974bf897e589dd1851141ed6406b3d34b7057
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index f3e15ec3600a..c6bfe757aeee 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -12,14 +12,14 @@ let
           type = types.str;
           description = "Docker image to run.";
         };
-        args = mkOption {
+        cmd = mkOption {
           type =  with types; listOf string;
           default = [];
-          description = "Args to pass to the image.";
+          description = "Commandline arguments to pass to the image's entrypoint.";
         };
         entrypoint = mkOption {
           type = types.nullOr types.string;
-          description = "Overwrite the default ENTRYPOINT of the image.";
+          description = "Overwrite the default entrypoint of the image.";
           default = null;
         };
         volumes = mkOption {
@@ -57,7 +57,7 @@ let
           container.image
         ]
       );
-      scriptArgs = lib.escapeShellArgs container.args;
+      scriptArgs = lib.escapeShellArgs container.cmd;
       preStop = "${pkgs.docker}/bin/docker stop ${containerName}";
       reload = "${pkgs.docker}/bin/docker restart ${containerName}";
       serviceConfig = {
@@ -78,7 +78,11 @@ in {
   };
 
   config = {
+
     systemd.services = lib.mapAttrs' (n: v: lib.nameValuePair "docker-${n}" (mkService n v)) cfg;
+
+    virtualisation.docker.enable = true;
+
   };
 
 }
