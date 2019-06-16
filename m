From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] docker-containers: labels option is now an attrset
Date: Sun, 16 Jun 2019 20:32:47 +0000
Message-ID: <63241.patch.35b99858f070@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/35b99858f070ebfbe2a53ac3653f7e28ccb740bc
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves a problem where you could have multiple labels with the same key.
---
 .../modules/virtualisation/docker-containers.nix  | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index b2d27aca5814..3c84c98a7ec0 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -71,15 +71,22 @@ let
         };
 
         labels = mkOption {
-          type = with types; listOf str;
-          default = [];
+          type = with types; attrsOf str;
+          default = {};
           description = ''
-            Labels that should be set on this container.
+            Labels that should be applied to this container.
 
             For more details on labels, refer to the
             <link xlink:href="https://docs.docker.com/config/labels-custom-metadata/">
             Docker documentation</link>
           '';
+          example = literalExample ''
+            {
+              "traefik.port" = "80";
+              "traefik.enable" = "true"
+              "mylabel.container.is-cool" = "true";
+            }
+        '';
         };
 
         log-driver = mkOption {
@@ -239,7 +246,7 @@ let
           ++ (mapAttrsToList (k: v: "-e ${escapeShellArg k}=${escapeShellArg v}") container.environment)
           ++ optional (container.hostname != null)
           "-h ${escapeShellArg container.hostname}"
-          ++ map (l: "-l ${escapeShellArg l}") container.labels
+          ++ (mapAttrsToList (k: v: "-l ${escapeShellArg k}=${escapeShellArg v}") container.labels)
           ++ map (p: "-p ${escapeShellArg p}") container.ports
           ++ optional (container.user != null) "-u ${escapeShellArg container.user}"
           ++ map (v: "-v ${escapeShellArg v}") container.volumes
