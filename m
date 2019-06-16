From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] docker-containers: Add more container launch options
Date: Sun, 16 Jun 2019 20:32:45 +0000
Message-ID: <63241.patch.f4c077ee1f89@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/f4c077ee1f89418fe253ffd474e49cd8f7d43d0c
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds extra configuration options for devices, container hostname, labels, and container network.
---
 .../virtualisation/docker-containers.nix      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 3e882a1383ff..3ae76eaa61f2 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -24,6 +24,26 @@ let
           '';
         };
 
+        devices = mkOption {
+          type = with types; listOf str;
+          default = [];
+          description = ''
+            List of Linux devices to directly expose to this container.
+            Use with caution; mappings can potentially give far more access than you perhaps intend!
+
+            There are also some mount options available
+            as a third field; please refer to the
+            <link xlink:href="https://docs.docker.com/engine/reference/commandline/run/#add-host-device-to-container---device">
+            docker engine documentation</link> for details.
+          '';
+          example = literalExample ''
+            [
+              "/dev/dvb:/dev/dvb"
+              "/dev/dri:/dev/dri:r"
+            ]
+          '';
+        };
+
         entrypoint = mkOption {
           type = with types; nullOr str;
           description = "Overwrite the default entrypoint of the image.";
@@ -43,6 +63,25 @@ let
         '';
         };
 
+        hostname = mkOption {
+          type = with types; nullOr str;
+          description = "Set the hostname inside the container. Not required if using Host networking.";
+          default = null;
+          example = "MyFancyDockerContainer";
+        };
+
+        labels = mkOption {
+          type = with types; listOf str;
+          default = [];
+          description = ''
+            Labels that should be set on this container.
+
+            For more details on labels, refer to the
+            <link xlink:href="https://docs.docker.com/config/labels-custom-metadata/">
+            Docker documentation</link>
+          '';
+        };
+
         log-driver = mkOption {
           type = types.str;
           default = "none";
@@ -60,6 +99,21 @@ let
           '';
         };
 
+        network = mkOption {
+          type = types.str;
+          default = "bridge";
+          description = ''
+            Network setting for the container.  The default of
+            <literal>"bridge"</literal> means that the container will be
+            connected to the default Docker bridge network.
+
+            For more details and a full list of options, refer to the
+            <link xlink:href="https://docs.docker.com/engine/reference/run/#network-settings">
+            Docker engine documentation</link>
+          '';
+          example = "host"
+        };
+
         ports = mkOption {
           type = with types; listOf str;
           default = [];
@@ -174,9 +228,14 @@ let
         "--rm"
         "--name=%n"
         "--log-driver=${container.log-driver}"
+        "--network=${container.network}"
       ] ++ optional (container.entrypoint != null)
         "--entrypoint=${escapeShellArg container.entrypoint}"
+        ++ map (d: "--device ${escapeShellArg d}") container.devices
         ++ (mapAttrsToList (k: v: "-e ${escapeShellArg k}=${escapeShellArg v}") container.environment)
+        ++ optional (container.hostname != null)
+        "-h ${escapeShellArg container.hostname}"
+        ++ map (l: "-l ${escapeShellArg l}") container.labels
         ++ map (p: "-p ${escapeShellArg p}") container.ports
         ++ optional (container.user != null) "-u ${escapeShellArg container.user}"
         ++ map (v: "-v ${escapeShellArg v}") container.volumes
