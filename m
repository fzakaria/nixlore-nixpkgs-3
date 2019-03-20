From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/metricbeat: init
Date: Wed, 20 Mar 2019 23:12:33 +0000
Message-ID: <57995.patch.775f0b09bbd2@nixpkgs.nixlore.dev>
In-Reply-To: <57995@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995/commits/775f0b09bbd20c6679e2c5071afc20d82d1c8833
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/logging/beats/metricbeat.nix     | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/services/logging/beats/metricbeat.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 564c4cddbba9..f2f29ee37757 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -341,6 +341,7 @@
   ./services/logging/syslog-ng.nix
   ./services/logging/syslogd.nix
   ./services/logging/beats/apm-server.nix
+  ./services/logging/beats/metricbeat.nix
   ./services/mail/clamsmtp.nix
   ./services/mail/davmail.nix
   ./services/mail/dkimproxy-out.nix
diff --git a/nixos/modules/services/logging/beats/metricbeat.nix b/nixos/modules/services/logging/beats/metricbeat.nix
new file mode 100644
index 000000000000..c40ef0cde99e
--- /dev/null
+++ b/nixos/modules/services/logging/beats/metricbeat.nix
@@ -0,0 +1,42 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  beatslib = import ./lib.nix { inherit lib pkgs; };
+
+  mkMetricbeatConfig = cfg: {
+
+    metricbeat.modules = cfg.modules;
+
+  };
+
+in
+{
+  options = {
+
+    services.beats.metricbeat = beatslib.mkCommonOptions {
+      name = "metricbeat";
+      defaults = { package = pkgs.metricbeat; };
+    } // {
+
+      modules = mkOption {
+        description = ''
+          Modules Configuration.
+
+          See <link xlink:hfref="https://github.com/elastic/beats/blob/master/metricbeat/metricbeat.reference.yml" />
+        '';
+        type = with types; listOf attrs;
+        default = [];
+      };
+
+    };
+  };
+
+  config = beatslib.mkNixosConfig {
+    mkBeatConfig = mkMetricbeatConfig;
+    cfg = config.services.beats.metricbeat;
+  };
+
+}
