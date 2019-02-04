From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] WIP: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 08:41:48 +0000
Message-ID: <55179.patch.2be46ee503c8@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/2be46ee503c8daaaa1a5dc1fe5cb1e7735f0ff26
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../virtualisation/docker-containers.nix      | 84 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 nixos/modules/virtualisation/docker-containers.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3ee242ab2226..e9b0b95b7310 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -851,6 +851,7 @@
   ./virtualisation/container-config.nix
   ./virtualisation/containers.nix
   ./virtualisation/docker.nix
+  ./virtualisation/docker-containers.nix
   ./virtualisation/ecs-agent.nix
   ./virtualisation/libvirtd.nix
   ./virtualisation/lxc.nix
diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
new file mode 100644
index 000000000000..f3e15ec3600a
--- /dev/null
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -0,0 +1,84 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.docker-containers;
+
+  dockerContainer =
+    { name, config, ... }: {
+
+      options = {
+        image = mkOption {
+          type = types.str;
+          description = "Docker image to run.";
+        };
+        args = mkOption {
+          type =  with types; listOf string;
+          default = [];
+          description = "Args to pass to the image.";
+        };
+        entrypoint = mkOption {
+          type = types.nullOr types.string;
+          description = "Overwrite the default ENTRYPOINT of the image.";
+          default = null;
+        };
+        volumes = mkOption {
+          type = with types; listOf string;
+          default = [];
+          description = "List of volumes to attach to this container.";
+          example = [
+            "volume_name:/path/inside/container"
+            "/path/on/host:/path/inside/container"
+          ];
+        };
+        extraDockerOptions = mkOption {
+          type = with types; listOf string;
+          default = [];
+          description = "Extra options for `docker run`.";
+          example = ["--network=host"];
+        };
+      };
+    };
+
+  mkService = name: container:
+    let containerName = "nixos-${name}"; in {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "docker.service" "docker.socket" ];
+      requires = [ "docker.service" "docker.socket" ];
+      script = lib.concatStringsSep " " ([
+        "exec ${pkgs.docker}/bin/docker run"
+        "--rm"
+        "--name=${containerName}"
+      ] ++ lib.optional (! isNull container.entrypoint)
+        "--entrypoint=${lib.escapeShellArg container.entrypoint}"
+        ++ (map (v: "-v ${lib.escapeShellArg v}") container.volumes)
+        ++ [
+          (lib.escapeShellArgs container.extraDockerOptions)
+          container.image
+        ]
+      );
+      scriptArgs = lib.escapeShellArgs container.args;
+      preStop = "${pkgs.docker}/bin/docker stop ${containerName}";
+      reload = "${pkgs.docker}/bin/docker restart ${containerName}";
+      serviceConfig = {
+        ExecStartPre = "-${pkgs.docker}/bin/docker rm -f ${containerName}";
+        ExecStopPost = "-${pkgs.docker}/bin/docker rm -f ${containerName}";
+        TimeoutStartSec = 0;
+        TimeoutStopSec = 120;
+        Restart = "always";
+      };
+    };
+
+in {
+
+  options.docker-containers = mkOption {
+    default = {};
+    type = types.attrsOf (types.submodule dockerContainer);
+    description = "Docker containers to run.";
+  };
+
+  config = {
+    systemd.services = lib.mapAttrs' (n: v: lib.nameValuePair "docker-${n}" (mkService n v)) cfg;
+  };
+
+}
