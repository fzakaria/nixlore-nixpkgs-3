From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nixos/mfi: remove
Date: Sun, 15 Oct 2017 20:31:53 +0000
Message-ID: <30448.patch.7ffc6db733fb@nixpkgs.nixlore.dev>
In-Reply-To: <30448@nixpkgs.nixlore.dev>
References: <30448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30448/commits/7ffc6db733fb2abb35b7f43e3b325ae3032bc028
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f0b5380442cf49d40d1b45cc307dc2b9b390820)
---
 nixos/modules/misc/ids.nix                |   2 -
 nixos/modules/services/networking/mfi.nix | 100 ----------------------
 2 files changed, 102 deletions(-)
 delete mode 100644 nixos/modules/services/networking/mfi.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 859838182ed4..0f3b8bcab8b0 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -254,7 +254,6 @@
       hydra-queue-runner = 235;
       hydra-www = 236;
       syncthing = 237;
-      mfi = 238;
       caddy = 239;
       taskd = 240;
       factorio = 241;
@@ -522,7 +521,6 @@
       octoprint = 230;
       radicale = 234;
       syncthing = 237;
-      #mfi = 238; # unused
       caddy = 239;
       taskd = 240;
       factorio = 241;
diff --git a/nixos/modules/services/networking/mfi.nix b/nixos/modules/services/networking/mfi.nix
deleted file mode 100644
index 775564a2c446..000000000000
--- a/nixos/modules/services/networking/mfi.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ config, lib, pkgs, utils, ... }:
-with lib;
-let
-  name = "Ubiquiti mFi Controller";
-  cfg = config.services.mfi;
-  stateDir = "/var/lib/mfi";
-  # XXX 2 runtime exceptions using jre8: JSPException on GET / ; can't initialize ./data/keystore on first run.
-  cmd = "@${pkgs.jre7}/bin/java java -jar ${stateDir}/lib/ace.jar";
-  mountPoints = [
-    { what = "${pkgs.mfi}/dl"; where = "${stateDir}/dl"; }
-    { what = "${pkgs.mfi}/lib"; where = "${stateDir}/lib"; }
-    { what = "${pkgs.mongodb248}/bin"; where = "${stateDir}/bin"; }
-    { what = "${cfg.dataDir}"; where = "${stateDir}/data"; }
-  ];
-  systemdMountPoints = map (m: "${utils.escapeSystemdPath m.where}.mount") mountPoints;
-  ports = [ 6080 6880 6443 6843 ];
-in
-{
-  options = {
-    services.mfi = {
-      enable = mkEnableOption name;
-      openPorts = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Whether to open TCP ports ${concatMapStrings (a: "${toString a} ") ports}for the services.";
-      };
-      dataDir = mkOption {
-        type = types.str;
-        default = "${stateDir}/data";
-        description = ''
-          Where to store the database and other data.
-
-          This directory will be bind-mounted to ${stateDir}/data as part of the service startup.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    networking.firewall.allowedTCPPorts = mkIf config.services.mfi.openPorts ports;
-
-    users.users.mfi = {
-      uid = config.ids.uids.mfi;
-      description = "mFi controller daemon user";
-      home = "${stateDir}";
-    };
-
-    # We must create the binary directories as bind mounts instead of symlinks
-    # This is because the controller resolves all symlinks to absolute paths
-    # to be used as the working directory.
-    systemd.mounts = map ({ what, where }: {
-        bindsTo = [ "mfi.service" ];
-        partOf = [ "mfi.service" ];
-        unitConfig.RequiresMountsFor = stateDir;
-        options = "bind";
-        what = what;
-        where = where;
-      }) mountPoints;
-
-    systemd.services.mfi = {
-      description = "mFi controller daemon";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ] ++ systemdMountPoints;
-      partOf = systemdMountPoints;
-      bindsTo = systemdMountPoints;
-      unitConfig.RequiresMountsFor = stateDir;
-
-      preStart = ''
-        # Clear ./webapps each run.
-        rm -rf                               "${stateDir}/webapps"
-        mkdir -p                             "${stateDir}/webapps"
-        ln -s "${pkgs.mfi}/webapps/ROOT.war" "${stateDir}/webapps"
-
-        # Copy initial config only once.
-        test -e "${stateDir}/conf" || cp -ar "${pkgs.mfi}/conf" "${stateDir}/conf"
-        test -e "${stateDir}/data" || cp -ar "${pkgs.mfi}/data" "${stateDir}/data"
-
-        # Fix Permissions.
-        # (Bind-mounts cause errors; ignore exit codes)
-        chown -fR mfi:      "${stateDir}" || true
-        chmod -fR u=rwX,go= "${stateDir}" || true
-      '';
-
-      postStop = ''
-        rm -rf "${stateDir}/webapps"
-      '';
-
-      serviceConfig = {
-        Type = "simple";
-        ExecStart = "${cmd} start";
-        ExecStop = "${cmd} stop";
-        User = "mfi";
-        PermissionsStartOnly = true;
-        UMask = "0077";
-        WorkingDirectory = "${stateDir}";
-      };
-    };
-  };
-}
