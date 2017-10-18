From: "Casey Ransom" <cransom@referentiallabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netdata service: fix permissions for apps.plugin
Date: Wed, 18 Oct 2017 19:06:40 +0000
Message-ID: <30550.patch.4db7845db163@nixpkgs.nixlore.dev>
In-Reply-To: <30550@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550/commits/4db7845db1634a3d09423e88b4b22d1dafed3639
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apps.plugin requires capabilities for full process monitoring. Add a
setuid and new derivation to include that data as netdata doesn't
support using multiple plugin directories yet.
---
 nixos/modules/services/monitoring/netdata.nix | 64 +++++++++++++++----
 nixos/release.nix                             |  1 +
 nixos/tests/netdata.nix                       | 25 ++++++++
 3 files changed, 79 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/netdata.nix

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index e1fde4fc9500..d0d8b7792064 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -4,19 +4,34 @@ with lib;
 
 let
   cfg = config.services.netdata;
+  localConfig = {
+    global = {
+      "plugins directory" =  "${netdataWrapped}/libexec/netdata/plugins.d";
+    };
+  };
 
-  configFile = pkgs.writeText "netdata.conf" cfg.configText;
+  mkConfig = generators.toINI {} (recursiveUpdate localConfig cfg.config);
+  configFile = pkgs.writeText "netdata.conf" (if cfg.configText != null then cfg.configText else mkConfig);
 
   defaultUser = "netdata";
+  netdataWrapped = pkgs.stdenv.mkDerivation {
+    name = "netdataWrapped";
+    buildInputs = [ pkgs.netdata ];
+    builder = pkgs.writeText "builder.sh" ''
+      source $stdenv/setup
+      mkdir -p $out/libexec/netdata/plugins.d
+      echo '#!${pkgs.bash}/bin/bash
+      exec /run/wrappers/bin/apps.plugin $@
+      ' >$out/libexec/netdata/plugins.d/apps.plugin
+      chmod 755 $out/libexec/netdata/plugins.d/apps.plugin
+      cp -rpn ${pkgs.netdata}/* $out/
+    '';
+  };
 
 in {
   options = {
     services.netdata = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to enable netdata monitoring.";
-      };
+      enable = mkEnableOption "netdata";
 
       user = mkOption {
         type = types.str;
@@ -31,9 +46,9 @@ in {
       };
 
       configText = mkOption {
-        type = types.lines;
-        default = "";
-        description = "netdata.conf configuration.";
+        type = types.nullOr types.str;
+        description = "Verbatim netdata.conf, cannot be combined with config";
+        default = null;
         example = ''
           [global]
           debug log = syslog
@@ -42,11 +57,29 @@ in {
         '';
       };
 
+      config = mkOption {
+        type = types.attrsOf types.attrs;
+        default = {};
+        description = "netdata.conf configuration as nix attributes. cannot be combined with configText.";
+        example = literalExample ''
+          global = {
+            "debug log" = "syslog";
+            "access log" = "syslog";
+            "error log" = "syslog";
+          };
+        '';
+        };
+      };
     };
-  };
 
   config = mkIf cfg.enable {
+    assertions =
+      [ { assertion = cfg.config != {} -> cfg.configText == null ;
+          message = "Cannot specify both config and configText";
+        }
+      ];
     systemd.services.netdata = {
+      path = with pkgs; [ gawk curl ];
       description = "Real time performance monitoring";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
@@ -61,11 +94,20 @@ in {
         User = cfg.user;
         Group = cfg.group;
         PermissionsStartOnly = true;
-        ExecStart = "${pkgs.netdata}/bin/netdata -D -c ${configFile}";
+        ExecStart = "${netdataWrapped}/bin/netdata -D -c ${configFile}";
         TimeoutStopSec = 60;
       };
     };
 
+    security.wrappers."apps.plugin" = {
+      source = "${pkgs.netdata}/libexec/netdata/plugins.d/apps.plugin";
+      capabilities = "cap_dac_read_search,cap_sys_ptrace+ep";
+      owner = "netdata";
+      group = "netdata";
+      permissions = "u+rx,g+rx,o-rwx";
+    };
+
+
     users.extraUsers = optional (cfg.user == defaultUser) {
       name = defaultUser;
     };
diff --git a/nixos/release.nix b/nixos/release.nix
index 63f739e8e896..5f2bc8b5341b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -291,6 +291,7 @@ in rec {
   tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
   tests.nat.firewall-conntrack = callTest tests/nat.nix { withFirewall = true; withConntrackHelpers = true; };
   tests.nat.standalone = callTest tests/nat.nix { withFirewall = false; };
+  tests.netdata = callTest tests/netdata.nix { };
   tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
   tests.networking.scripted = callSubTests tests/networking.nix { networkd = false; };
   # TODO: put in networking.nix after the test becomes more complete
diff --git a/nixos/tests/netdata.nix b/nixos/tests/netdata.nix
new file mode 100644
index 000000000000..f4277e51e213
--- /dev/null
+++ b/nixos/tests/netdata.nix
@@ -0,0 +1,25 @@
+# This test runs netdata and checks for data via apps.plugin
+
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "netdata";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ cransom ];
+  };
+
+  nodes = {
+    netdata =
+      { config, pkgs, ... }:
+        {
+          environment.systemPackages = with pkgs; [ curl jq ];
+          services.netdata.enable = true;
+        };
+    };
+
+  testScript = ''
+    startAll;
+
+    $netdata->waitForUnit("netdata.service");
+    #check if netdata can read disk ops for root owned processes. if > 0, successful. verifies both netdata working and apps.plugin has elevated capabilities.
+    $netdata->waitUntilSucceeds("curl -s http://localhost:19999/api/v1/data\?chart=users.pwrites | jq -e '[.data[range(10)][.labels | indices(\"root\")[0]]] | add | . > 0'") ;
+  '';
+})
