From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searx: add module
Date: Fri, 07 Mar 2014 19:18:10 +0000
Message-ID: <1896.patch.2f4d3a8f1080@nixpkgs.nixlore.dev>
In-Reply-To: <1896@nixpkgs.nixlore.dev>
References: <1896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1896/commits/2f4d3a8f1080d8d00ed4e890970d66948297788c
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  |  2 +
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/networking/searx.nix | 76 +++++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/networking/searx.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index ae7a8234e071..e50819d6d001 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -115,6 +115,7 @@
       nix-ssh = 104;
       dictd = 105;
       couchdb = 106;
+      searx = 107;
 
       # When adding a uid, make sure it doesn't match an existing gid.
 
@@ -208,6 +209,7 @@
       keys = 96;
       dictd = 105;
       couchdb = 106;
+      searx = 107;
 
       # When adding a gid, make sure it doesn't match an existing uid.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 94c1667d39da..3a5eee1e3c69 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -189,6 +189,7 @@
   ./services/networking/rdnssd.nix
   ./services/networking/rpcbind.nix
   ./services/networking/sabnzbd.nix
+  ./services/networking/searx.nix
   ./services/networking/supybot.nix
   ./services/networking/ssh/lshd.nix
   ./services/networking/ssh/sshd.nix
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
new file mode 100644
index 000000000000..e777239d4783
--- /dev/null
+++ b/nixos/modules/services/networking/searx.nix
@@ -0,0 +1,76 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+
+  cfg = config.services.searx;
+
+  configFile = cfg.configFile;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.searx = {
+
+      enable = mkOption {
+        default = false;
+        description = "
+          Whether to enable the Searx server.
+        ";
+      };
+
+      configFile = mkOption {
+        default = "";
+        description = "
+          The path of the Searx server configuration file. If no file
+          is specified, a default file is used (default config file has
+          debug mode enabled).
+        ";
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.searx.enable {
+
+    users.extraUsers.searx =
+      { uid = config.ids.uids.searx;
+        description = "Searx user";
+        createHome = true;
+        home = "/var/lib/searx";
+      };
+
+    users.extraGroups.searx =
+      { gid = config.ids.gids.searx;
+      };
+
+    systemd.services.searx =
+      {
+        description = "Searx server, the meta search engine.";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig.User = "searx";
+        script = ''
+            if [ -z "${configFile}" ]; then
+              exec ${pkgs.pythonPackages.searx}/bin/searx-run
+            else
+              SEARX_SETTINGS_PATH="${configFile}" exec ${pkgs.pythonPackages.searx}/bin/searx-run
+            fi
+        '';
+      };
+
+    environment.systemPackages = [ pkgs.pythonPackages.searx ];
+
+  };
+
+}
