From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drone-server: init
Date: Sat, 23 Nov 2019 15:55:47 +0000
Message-ID: <73971.patch.bdb36694e328@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971/commits/bdb36694e328c48e4251ce5e39dbcdee2a0b5862
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../continuous-integration/drone-server.nix   | 153 ++++++++++++++++++
 3 files changed, 156 insertions(+)
 create mode 100644 nixos/modules/services/continuous-integration/drone-server.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f8b188e7b1c6..44a7b7108cd3 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -346,6 +346,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      drone = 317;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -647,6 +648,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      drone = 317;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6b578cd5619f..600bcdbfef63 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -247,6 +247,7 @@
   ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildbot/worker.nix
   ./services/continuous-integration/buildkite-agent.nix
+  ./services/continuous-integration/drone.nix
   ./services/continuous-integration/hail.nix
   ./services/continuous-integration/hydra/default.nix
   ./services/continuous-integration/gitlab-runner.nix
diff --git a/nixos/modules/services/continuous-integration/drone-server.nix b/nixos/modules/services/continuous-integration/drone-server.nix
new file mode 100644
index 000000000000..70a89d14fa5a
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/drone-server.nix
@@ -0,0 +1,153 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.drone-server;
+in {
+  options.services.drone-server = {
+    enable = mkEnableOption "Drone server";
+
+    config = mkOption {
+      default = { };
+      type = with types; attrsOf str;
+      description = ''
+        Configuration (environment variables) for Drone server.
+
+        Consult https://docs.drone-server.io/installation/reference/ for the full list.
+      '';
+    };
+
+    user = mkOption {
+      default = "drone-server";
+      type = types.str;
+      description = ''
+        User the Drone server should execute under.
+      '';
+    };
+
+    group = mkOption {
+      default = "drone-server";
+      type = types.str;
+      description = ''
+        If the default user "drone-server" is configured then this is the primary group of that user.
+      '';
+    };
+
+    extraGroups = mkOption {
+      default = [ ];
+      example = [ "wheel" "docker" ];
+      description = ''
+        List of extra groups that the "drone-server" user should be a part of.
+      '';
+    };
+
+    extraDockerOptions = mkOption {
+      default = [ "--restart=always" "--detach=true" ];
+      example = [ "--restart=unless-stopped" "--detach=true" ];
+      type = with types; listOf str;
+      description = ''
+        Specifies the extra options to pass to Docker.
+      '';
+    };
+
+    hostName = mkOption {
+      example = "drone.example.com";
+      type = types.str;
+      description = ''
+        Specifies the external hostname or IP address of the Drone server.
+
+        If using an IP address, a port can also be specified.
+      '';
+    };
+
+    image = mkOption {
+      default = "drone/drone:1";
+      example = "drone/drone:latest";
+      type = types.str;
+      description = ''
+        Specifies the Docker image to use for Drone server server.
+      '';
+    };
+
+    listenAddress = mkOption {
+      default = "0.0.0.0";
+      example = "localhost";
+      type = types.str;
+      description = ''
+        Specifies the bind address on which the Drone server container HTTP interface listens.
+      '';
+    };
+
+    port = mkOption {
+      default = 80;
+      type = types.port;
+      description = ''
+        Specifies port number on which the Drone server container HTTP interface listens.
+      '';
+    };
+
+    provider = mkOption {
+      type = types.enum [
+        "github"
+        "bitbucket-cloud"
+        "bitbucket-server"
+        "gitlab"
+        "gitea"
+        "gogs"
+      ];
+      description = ''
+        Specifies the Source Control Management provider for Drone server to integrate with.
+      '';
+    };
+
+    sslPort = mkOption {
+      default = 443;
+      type = with types; nullOr port;
+      description = ''
+        Specifies port number on which the Drone server container HTTPS interface listens.
+      '';
+    };
+
+    workDir = mkOption {
+      default = "/var/lib/drone-server";
+      type = types.str;
+      description = ''
+        Specifies the working directory in which the Drone server container volume resides.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.drone-server.config = {
+      DRONE_AGENTS_ENABLED = "true";
+      DRONE_SERVER_HOSTNAME = cfg.hostName;
+      DRONE_SERVER_PROTO = if cfg.sslPort != null then "https" else "http";
+    };
+
+    users.groups = optional (cfg.group == "drone-server") {
+      name = "drone-server";
+      gid = config.ids.gids.drone-server;
+    };
+
+    users.users = optional (cfg.user == "drone-server") {
+      name = "drone-server";
+      description = "drone-server user";
+      createHome = true;
+      home = cfg.workDir;
+      group = cfg.group;
+      extraGroups = cfg.extraGroups;
+      useDefaultShell = true;
+      uid = config.ids.uids.drone-server;
+    };
+
+    virtualisation.docker.enable = mkDefault true;
+
+    docker-containers.drone-server = {
+      inherit (cfg) image extraDockerOptions;
+      environment = cfg.config;
+      ports = [ "${cfg.port}:80" ]
+        ++ optional (cfg.sslPort != null) "${cfg.sslPort}:443";
+      volumes = [ "${cfg.workDir}:/data" ];
+    };
+  };
+}
