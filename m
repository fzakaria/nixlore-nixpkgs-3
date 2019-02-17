From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/icingaweb2-audit: Init both module and pkg
Date: Sun, 17 Feb 2019 20:38:39 +0000
Message-ID: <55968.patch.87c440dada3e@nixpkgs.nixlore.dev>
In-Reply-To: <55968@nixpkgs.nixlore.dev>
References: <55968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55968/commits/87c440dada3e3650a366fc4c701d7bd02afcf07b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../web-apps/icingaweb2/module-audit.nix      | 69 +++++++++++++++++++
 .../icingaweb2/module-audit/default.nix       | 24 +++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/icingaweb2/module-audit.nix
 create mode 100644 pkgs/servers/icingaweb2/module-audit/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7063a5e6656b..ef1bd0a021a1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -717,6 +717,7 @@
   ./services/web-apps/codimd.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
+  ./services/web-apps/icingaweb2/module-audit.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/nextcloud.nix
diff --git a/nixos/modules/services/web-apps/icingaweb2/module-audit.nix b/nixos/modules/services/web-apps/icingaweb2/module-audit.nix
new file mode 100644
index 000000000000..71927b9f69ba
--- /dev/null
+++ b/nixos/modules/services/web-apps/icingaweb2/module-audit.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }: with lib; let
+  cfg = config.services.icingaweb2.modules.audit;
+
+  configIni = ''
+    [log]
+    type = "${cfg.log}"
+    ${optionalString (cfg.log == "syslog") ''
+      ident = "${cfg.syslogApplication}"
+      facility = "${cfg.syslogFacility}"
+    ''}
+    ${optionalString (cfg.log == "file") ''path = "${cfg.logFile}"''}
+
+    [stream]
+    format = "${if cfg.logJSON then "json" else "none"}"
+    path = "${cfg.logFileJSON}"
+  '';
+
+in {
+  options.services.icingaweb2.modules.audit = with types; {
+    enable = mkEnableOption "the icingaweb2 audit module";
+
+    mutableAuditConfig = mkOption {
+      type = bool;
+      default = false;
+      description = "Make config.ini of the audit module mutable (e.g. via the web interface).";
+    };
+
+    log = mkOption {
+      type = enum [ "none" "syslog" "file" ];
+      default = "none";
+      description = "Target of the human-readable log.";
+    };
+
+    syslogApplication = mkOption {
+      type = str;
+      default = "icingaweb2-audit";
+      description = "Application name to log under";
+    };
+
+    syslogFacility = mkOption {
+      type = enum [ "auth" "authpriv" "user" "local0" "local1" "local2" "local3" "local4" "local5" "local6" "local7" ];
+      default = "auth";
+      description = "Syslog facility to log to";
+    };
+
+    logFile = mkOption {
+      type = str;
+      default = "/var/log/icingaweb2/audit.log";
+      description = "Full path to the standard log file";
+    };
+
+    logJSON = mkOption {
+      type = bool;
+      default = false;
+      description = "Also log machine-parsable JSON objects";
+    };
+
+    logFileJSON = mkOption {
+      type = str;
+      default = "/var/log/icingaweb2/audit.json";
+      description = "Full path to the JSON log file";
+    };
+  };
+
+  config = mkIf (config.services.icingaweb2.enable && cfg.enable) {
+    environment.etc = { "icingaweb2/enabledModules/audit" = { source = "${pkgs.icingaweb2Modules.module-audit}"; }; }
+      // optionalAttrs (!cfg.mutableAuditConfig) { "icingaweb2/modules/audit/config.ini".text = configIni; };
+  };
+}
diff --git a/pkgs/servers/icingaweb2/module-audit/default.nix b/pkgs/servers/icingaweb2/module-audit/default.nix
new file mode 100644
index 000000000000..b2d7c3f397bc
--- /dev/null
+++ b/pkgs/servers/icingaweb2/module-audit/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, fetchFromGitHub }: with lib; stdenv.mkDerivation rec {
+  name = "icingaweb2-module-audit";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Icinga";
+    repo = name;
+    rev = "v${version}";
+    sha256 = "1klaxd60ba6yg227vjag1pqszdp358a7qr56vzhfp98yj36g4754";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "Audit module for Icingaweb 2";
+    homepage = "https://github.com/Icinga/icingaweb2-module-audit";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee63a3b3f3c..861257f347d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13596,6 +13596,7 @@ in
 
   icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = {
+    module-audit = callPackage ../servers/icingaweb2/module-audit { };
     theme-april = callPackage ../servers/icingaweb2/theme-april { };
     theme-lsd = callPackage ../servers/icingaweb2/theme-lsd { };
     theme-particles = callPackage ../servers/icingaweb2/theme-particles { };
