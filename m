From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add newrelic-sysmond service.
Date: Thu, 06 Feb 2014 02:19:04 +0000
Message-ID: <1687.patch.5ad4a30fd664@nixpkgs.nixlore.dev>
In-Reply-To: <1687@nixpkgs.nixlore.dev>
References: <1687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1687/commits/5ad4a30fd664e3da1d7b485f40aaf35b5659b8d9
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service allows trivial integration with New Relic server
monitoring, by just specifying:

  services.nrsysmond.enable  = true;
  services.nrsysmond.license = "<license key>";

in your configuration.nix.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/misc/ids.nix                    |   1 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/newrelic-sysmond.nix  | 157 ++++++++++++++++++
 3 files changed, 159 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/newrelic-sysmond.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 16eec9043212..d11fcd30dfb6 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -110,6 +110,7 @@
       openldap = 99;
       memcached = 100;
       cgminer = 101;
+      newrelic = 102;
 
       # When adding a uid, make sure it doesn't match an existing gid.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa4bada8b28b..8d00e9ff241b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -133,6 +133,7 @@
   ./services/monitoring/monit.nix
   ./services/monitoring/munin.nix
   ./services/monitoring/nagios/default.nix
+  ./services/monitoring/newrelic-sysmond.nix
   ./services/monitoring/smartd.nix
   ./services/monitoring/statsd.nix
   ./services/monitoring/systemhealth.nix
diff --git a/nixos/modules/services/monitoring/newrelic-sysmond.nix b/nixos/modules/services/monitoring/newrelic-sysmond.nix
new file mode 100644
index 000000000000..5b7648e92335
--- /dev/null
+++ b/nixos/modules/services/monitoring/newrelic-sysmond.nix
@@ -0,0 +1,157 @@
+{ config, pkgs, ...}:
+
+with pkgs.lib;
+
+let
+  cfg = config.services.nrsysmond;
+
+  configFile = pkgs.writeText "nrsysmond.cfg" ''
+    license_key=${cfg.license}
+    loglevel=${cfg.loglevel}
+    logfile=${toString cfg.logfile}
+    ${if cfg.proxy != "" then ("proxy="+cfg.proxy) else ""}
+    ssl=${if cfg.ssl then "true" else "false"}
+    ssl_ca_bundle=${toString cfg.sslBundle}
+    ssl_ca_path=${toString cfg.sslPath}
+    pidfile=${toString cfg.pidfile}
+    collector_host=${cfg.collectorHost}
+    timeout=${toString cfg.timeout}
+  '';
+
+in
+{
+  options = {
+    services.nrsysmond = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = '';
+          If enabled, start the New Relic system monitor daemon.
+        '';
+      };
+
+      license = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          40-character hexadecimal string provided by New Relic,
+          required for the monitor to start.
+        '';
+      };
+
+      loglevel = mkOption {
+        type    = types.str;
+        default = "info";
+        description = ''
+          Level of detail you want in the logfile. Valid values are:
+            - error
+            - warning
+            - info
+            - verbose
+            - debug
+            - verbosedebug
+        '';
+      };
+
+      logfile = mkOption {
+        type    = types.path;
+        default = "/var/log/newrelic/nrsysmond.log";
+        description = ''
+          Name of the file where the monitor stores log messages.
+        '';
+      };
+
+      proxy = mkOption {
+        type    = types.str;
+        default = "";
+        description = ''
+          Name and (optional) login credentials of the proxy server to
+          use for communication with the New Relic connector.
+        '';
+      };
+
+      ssl = mkOption {
+        type    = types.bool;
+        default = true;
+        description = ''
+          Whether or not to use Secure Sockets Layer (SSL) for
+          communication with the New Relic connector.
+        '';
+      };
+
+      sslBundle = mkOption {
+        type    = types.path;
+        default = "/etc/ssl/certs/ca-bundle.crt";
+        description = ''
+          The path of a PEM-encoded Certificate Authority (CA) bundle
+          to use for SSL connections.
+        '';
+      };
+
+      sslPath = mkOption {
+        type    = types.path;
+        default = "/etc/ssl/certs";
+        description = ''
+          If your SSL installation does not use CA bundles, but rather
+          has a directory with PEM-encoded Certificate Authority
+          files, set this option to the name of the directory that
+          contains all the CA files.
+        '';
+      };
+
+      pidfile = mkOption {
+        type    = types.path;
+        default = "/tmp/nrsysmond.pid";
+        description = ''
+          Name of a file where the monitoring daemon will store its PID.
+        '';
+      };
+
+      collectorHost = mkOption {
+        type        = types.str;
+        default     = "collector.newrelic.com";
+        description = ''
+          The name of the New Relic collector to connect to.
+        '';
+      };
+
+      timeout = mkOption {
+        type        = types.int;
+        default     = 30;
+        description = ''
+          How long the monitor should wait to contact the collector
+          host.
+        '';
+      };
+    };
+  };
+
+  config = mkIf config.services.nrsysmond.enable {
+    assertions = singleton {
+      assertion = stringLength cfg.license == 40;
+      message   = "New Relic license key required to be a 40 character hex string";
+    };
+
+    users.extraUsers = singleton {
+      name        = "newrelic";
+      uid         = config.ids.uids.newrelic;
+      description = "New Relic daemon user";
+      home        = "/var/log/newrelic/";
+      createHome  = true;
+    };
+
+    systemd.services.nrsysmond = {
+      description = "New Relic system monitor";
+      wantedBy    = [ "multi-user.target" ];
+      serviceConfig = {
+        Type      = "forking";
+        PIDFile   = cfg.pidfile;
+        Restart   = "always";
+        User      = "newrelic";
+        ExecStart = "${pkgs.newrelic_sysmond}/bin/nrsysmond -c ${configFile}";
+      };
+    };
+
+    environment.systemPackages = [ pkgs.newrelic_sysmond ];
+  };
+}
