From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/prometheus-exporters-dnssec: optionally check config before deployment
Date: Thu, 31 Dec 2026 10:16:50 +0000
Message-ID: <609770.patch.f56257263210@nixpkgs.nixlore.dev>
In-Reply-To: <609770@nixpkgs.nixlore.dev>
References: <609770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609770/commits/f5625726321078e648a461d81cb8ed86ac3c4f26
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/dnssec.nix           | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
index fe5e1e717c68..aebf2cb2e880 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
@@ -6,6 +6,18 @@
 }:
 let
   cfg = config.services.prometheus.exporters.dnssec;
+
+  checkConfig =
+    pkgs.runCommand "checked-dnssec-exporter.conf"
+      {
+        preferLocalBuild = true;
+        inherit configFile;
+      }
+      ''
+        ${lib.getExe cfg.package} -check -config $configFile
+        cat <$configFile >$out
+      '';
+
   configFormat = pkgs.formats.toml { };
   configFile = configFormat.generate "dnssec-checks.toml" cfg.configuration;
 in
@@ -62,16 +74,25 @@ in
       example = "10s";
     };
 
+    enableConfigCheck = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to run a correctness check for the configuration file. This depends
+        on the configuration file residing in the nix-store.
+      '';
+    };
   };
 
   serviceOpts = {
     serviceConfig =
       let
+        checkedConfig = if cfg.enableConfigCheck then checkConfig cfg.configFile else configFile;
         startScript = pkgs.writeShellScriptBin "prometheus-dnssec-exporter-start" "${lib.concatStringsSep
           " "
           (
             [ "${lib.getExe cfg.package}" ]
-            ++ lib.optionals (cfg.configuration != null) [ "-config ${configFile}" ]
+            ++ lib.optionals (cfg.configuration != null) [ "-config ${checkedConfig}" ]
             ++ lib.optionals (cfg.listenAddress != null) [
               "-listen-address ${lib.escapeShellArg cfg.listenAddress}:${toString cfg.port}"
             ]
