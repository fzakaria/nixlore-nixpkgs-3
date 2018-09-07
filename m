From: "sterfield" <sterfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Sickrage: init at v2018.07.21-1
Date: Fri, 07 Sep 2018 20:24:58 +0000
Message-ID: <46340.patch.3eb3c81986b4@nixpkgs.nixlore.dev>
In-Reply-To: <46340@nixpkgs.nixlore.dev>
References: <46340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46340/commits/3eb3c81986b415c18aef56763c5a15630d92155e
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/misc/sickrage.nix | 48 ++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/services/misc/sickrage.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4795922abcfb..4fef67dc19d6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -393,6 +393,7 @@
   ./services/misc/serviio.nix
   ./services/misc/safeeyes.nix
   ./services/misc/siproxd.nix
+  ./services/misc/sickrage.nix
   ./services/misc/snapper.nix
   ./services/misc/sonarr.nix
   ./services/misc/spice-vdagentd.nix
diff --git a/nixos/modules/services/misc/sickrage.nix b/nixos/modules/services/misc/sickrage.nix
new file mode 100644
index 000000000000..95e07251c546
--- /dev/null
+++ b/nixos/modules/services/misc/sickrage.nix
@@ -0,0 +1,48 @@
+{config, pkgs, lib, ...}:
+
+with lib;
+
+let cfg = config.services.sickrage;
+in {
+  options.services.sickrage = {
+    enable = mkOption {
+      description = "Activate Sickrage server";
+      type = types.bool;
+      visible = true;
+      default = false;
+    };
+    port = mkOption {
+      description = "Sickrage's listening port";
+      type = types.int;
+      visible = true;
+      default = 8001;
+    };
+  };
+
+
+  config = mkIf cfg.enable {
+    systemd.services.sickrage = {
+      enable = true;
+      after = ["network.target"];
+      description = "Sickrage server";
+      serviceConfig = {
+        Type = "forking";
+        User = "sickrage";
+        Group = "nogroup";
+        RuntimeDirectory = "sickrage";
+        StateDirectory = "sickrage";     
+        PIDFile = "/run/sickrage/sickrage.pid";
+        ExecStart = "/nix/store/niz2pzmfs0f0wkg64lbdrn2h8q7gzkyj-sickrage-v2018.07.18-2/SickBeard.py --daemon --datadir=/var/lib/sickrage --pidfile=/run/sickrage/sickrage.pid --port=${toString cfg.port}";
+      };
+      wantedBy = ["multi-user.target"];
+    };
+    users = {
+      users = {
+        sickrage = {
+         isSystemUser = true;
+         name = "sickrage";
+        };
+      };
+    };
+  };
+}
