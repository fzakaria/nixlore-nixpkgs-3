From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add support for burp services
Date: Sat, 20 Oct 2018 23:21:21 +0000
Message-ID: <48762.patch.0a86bcc96891@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762/commits/0a86bcc96891b5eea240cd51f8558c5c4278547c
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix             |   2 +
 nixos/modules/module-list.nix          |   2 +
 nixos/modules/services/backup/burp.nix | 451 +++++++++++++++++++++++++
 3 files changed, 455 insertions(+)
 create mode 100644 nixos/modules/services/backup/burp.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 61e7a6a8fc3d..99368ef0c735 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -353,6 +353,7 @@ in
       distcc = 321;
       webdav = 322;
       pipewire = 323;
+      burp = 324;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -660,6 +661,7 @@ in
       distcc = 321;
       webdav = 322;
       pipewire = 323;
+      burp = 324;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ee4b4e88a9d..97350f956d94 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -281,6 +281,8 @@
   ./services/backup/btrbk.nix
   ./services/backup/duplicati.nix
   ./services/backup/duplicity.nix
+  ./services/backup/burp.nix
+  ./services/backup/crashplan.nix
   ./services/backup/mysql-backup.nix
   ./services/backup/postgresql-backup.nix
   ./services/backup/postgresql-wal-receiver.nix
diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
new file mode 100644
index 000000000000..ff17e54b751f
--- /dev/null
+++ b/nixos/modules/services/backup/burp.nix
@@ -0,0 +1,451 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  libDir = "/var/lib/burp";
+
+  cfg = config.services.burp;
+  burp_conf = pkgs.writeText "burp.conf" ''
+    mode = client
+    pidfile = /run/burp/burp.pid
+
+    port = ${toString cfg.client.port}
+    status_port = ${toString cfg.client.status_port}
+    server = ${cfg.client.server}
+    password = ${cfg.client.password}
+    cname = ${cfg.client.cname}
+
+    ca_burp_ca = ${pkgs.burp}/bin/burp_ca
+    ca_csr_dir = ${cfg.client.ca_csr_dir}
+    ssl_cert_ca = ${cfg.client.ssl_cert_ca}
+    ssl_cert = ${cfg.client.ssl_cert}
+    ssl_key = ${cfg.client.ssl_key}
+    ssl_key_password = ${cfg.client.ssl_key_password}
+    ssl_peer_cn = ${cfg.client.ssl_peer_cn}
+
+    ${concatMapStringsSep "\n" (x: "include = " + x) cfg.client.includes}
+
+    ${concatMapStringsSep "\n" (x: "exclude = " + x) cfg.client.excludes}
+
+    nobackup = ${cfg.client.nobackup}
+
+    ${cfg.client.extraConfig}
+  '';
+
+  burp_server_conf = pkgs.writeText "burp-server.conf" ''
+    mode = server
+    pidfile = /run/burp/burp.server.pid
+
+    user = ${cfg.server.user}
+    group = ${cfg.server.group}
+
+    clientconfdir = ${cfg.server.clientconfdir}
+    ${concatMapStringsSep "\n" (x: "address = " + x) cfg.server.addresses}
+    port = ${toString cfg.server.port}
+    status_port = ${toString cfg.server.status_port}
+    directory = ${cfg.server.directory}
+    umask = ${toString cfg.server.umask}
+
+    ca_conf = ${cfg.server.ca_conf}
+    ca_name = ${cfg.server.ca_name}
+    ca_server_name = ${cfg.server.ca_server_name}
+    ca_burp_ca = ${pkgs.burp}/bin/burp_ca
+
+    ssl_cert_ca = ${cfg.server.ssl_cert_ca}
+    ssl_cert = ${cfg.server.ssl_cert}
+    ssl_key = ${cfg.server.ssl_key}
+    ssl_dhfile = ${cfg.server.ssl_dhfile}
+    ssl_key_password = ${cfg.server.ssl_key_password}
+    ssl_peer_cn = ${cfg.server.ssl_peer_cn}
+
+    ${concatMapStringsSep "\n" (x: "keep = " + toString x) cfg.server.keeps}
+
+    timer_script = ${cfg.server.timer_script}
+    ${concatMapStringsSep "\n" (x: "timer_arg = " + x) cfg.server.timer_args}
+
+    ${cfg.server.extraConfig}
+  '';
+
+in {
+  options = {
+    services.burp.client = {
+      enable = mkEnableOption "BURP client";
+
+      frequency = mkOption {
+        type = types.str;
+        default = "hourly";
+        description = ''
+          Controls how frequently the systemd timer is triggered and a backup
+          is attempted.
+          Backup frequency is still determined by the server, this
+          controls only how often the client tries.
+        '';
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 4971;
+        description = ''
+          Port used for backup communication
+        '';
+      };
+
+      status_port = mkOption {
+        type = types.int;
+        default = 4972;
+        description = ''
+          Port used for querying backup and server status
+        '';
+      };
+
+      server = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = ''
+          Address of burp server the client should contact
+        '';
+      };
+
+      cname = mkOption {
+        type = types.str;
+        default = "${config.networking.hostName}-nixos";
+        description = ''
+          Name the client should use to identify itself on the server
+        '';
+      };
+
+      password = mkOption {
+        type = types.str;
+        default = "change-this-password";
+        description = ''
+          Password used by the client for first contact with the server
+        '';
+      };
+
+      ca_csr_dir = mkOption {
+        type = types.str;
+        default = "${libDir}/CA-client";
+        description = ''
+          Location of client CA certificates
+        '';
+      };
+
+      ssl_cert_ca = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert_ca.pem";
+        description = ''
+          Location of client SSL certificate authority -
+          should refer to the same file on server and client
+        '';
+      };
+
+      ssl_cert = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert-client.pem";
+        description = ''
+          Location of client SSL certificate
+        '';
+      };
+
+      ssl_key = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert-client.key";
+        description = ''
+          Location of client SSL key
+        '';
+      };
+
+      ssl_key_password = mkOption {
+        type = types.str;
+        default = "change-this-password";
+        description = ''
+          SSL key password, for loading a certificate with encryption.
+        '';
+      };
+
+      ssl_peer_cn = mkOption {
+        type = types.str;
+        default = "burpserver";
+        description = ''
+          Common name in the certificate that the server gives the client
+        '';
+      };
+
+      includes = mkOption {
+        type = types.listOf types.str;
+        default = [ "/etc" "/root" "/var" "/home" ];
+        description = ''
+          Which locations to include in backup
+        '';
+      };
+
+      excludes = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = ''
+          Which locations to exclude from backup
+        '';
+      };
+
+      nobackup = mkOption {
+        type = types.str;
+        default = ".nobackup";
+        description = ''
+          Exclude folders containing a file with name
+        '';
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra configuration for burp client. Contents will be added verbatim to the
+          configuration file.
+        '';
+      };
+    };
+
+    services.burp.server = {
+      enable = mkEnableOption "BURP server";
+
+      user = mkOption {
+        type = types.str;
+        default = "burp";
+        description = ''
+          Run server as user
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "burp";
+        description = ''
+          Run server as group
+        '';
+      };
+
+      clientconfdir = mkOption {
+        type = types.str;
+        default = "${libDir}/clientconfdir";
+        description = ''
+          Location of client configuration files
+        '';
+      };
+
+      addresses = mkOption {
+        type = types.listOf types.str;
+        default = [ "127.0.0.1" ];
+        description = ''
+          Addresses to listen on
+        '';
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 4971;
+        description = ''
+          Port used for backup communication
+        '';
+      };
+
+      status_port = mkOption {
+        type = types.int;
+        default = 4972;
+        description = ''
+          Port used for querying backup and server status
+        '';
+      };
+
+      directory = mkOption {
+        type = types.str;
+        default = "/var/spool/burp";
+        description = ''
+          Backup storage location
+        '';
+      };
+
+      umask = mkOption {
+        type = types.str;
+        default = "0022";
+        description = ''
+          Umask of archives
+        '';
+      };
+
+      ca_conf = mkOption {
+        type = types.str;
+        default = "${libDir}/CA.cnf";
+        description = ''
+          Config file for CA generation
+        '';
+      };
+
+      ca_name = mkOption {
+        type = types.str;
+        default = "burpCA";
+        description = ''
+          Name of CA
+        '';
+      };
+
+      ca_server_name = mkOption {
+        type = types.str;
+        default = "burpserver";
+        description = ''
+          Common name in the certificate
+        '';
+      };
+
+      ca_csr_dir = mkOption {
+        type = types.str;
+        default = "${libDir}/CA-client";
+        description = ''
+          Location of client CA certificates
+        '';
+      };
+
+      ssl_cert_ca = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert_ca.pem";
+        description = ''
+          Location of client SSL certificate authority -
+          should refer to the same file on server and client
+        '';
+      };
+
+      ssl_cert = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert-client.pem";
+        description = ''
+          Location of client SSL certificate
+        '';
+      };
+
+      ssl_key = mkOption {
+        type = types.str;
+        default = "${libDir}/ssl_cert-client.key";
+        description = ''
+          Location of client SSL key
+        '';
+      };
+
+      ssl_dhfile = mkOption {
+        type = types.str;
+        default = "${libDir}/dhfile.pem";
+        description = ''
+          Server DH file.
+        '';
+      };
+
+      ssl_key_password = mkOption {
+        type = types.str;
+        default = "change-this-password";
+        description = ''
+          SSL key password, for loading a certificate with encryption.
+        '';
+      };
+
+      ssl_peer_cn = mkOption {
+        type = types.str;
+        default = "burpserver";
+        description = ''
+          Common name in the certificate that the server gives the client
+        '';
+      };
+
+      keeps = mkOption {
+        type = types.listOf types.int;
+        default = [ 7 ];
+        description = ''
+          How many backups to keep
+        '';
+      };
+
+      timer_script = mkOption {
+        type = types.str;
+        default = "${pkgs.burp}/scripts/timer_script";
+        description = ''
+          Timer script used to evaluate if it's backup time
+        '';
+      };
+
+      timer_args = mkOption {
+        type = types.listOf types.str;
+        default = [
+          "20h"
+          "Mon,Tue,Wed,Thu,Fri,00,01,02,03,04,05,19,20,21,22,23"
+          "Sat,Sun,00,01,02,03,04,05,06,07,08,17,18,19,20,21,22,23"
+        ];
+        description = ''
+          How often should backups be triggered
+        '';
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra configuration for burp client. Contents will be added verbatim to the
+          configuration file.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.client.enable or cfg.server.enable {
+    environment.systemPackages = [ pkgs.burp ];
+
+    users.extraUsers.burp = {
+      group = "burp";
+      uid = config.ids.uids.burp;
+      home = "${cfg.server.directory}";
+      createHome = true;
+      description = "BURP Server user";
+      shell = "${pkgs.bash}/bin/bash";
+    };
+
+    users.extraGroups.burp.gid = config.ids.gids.burp;
+
+    systemd.services.burp-server = mkIf cfg.server.enable {
+      description = "BURP Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.burp}/bin/burp -c ${burp_server_conf}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+      };
+    };
+
+    systemd.timers.burp = mkIf cfg.client.enable {
+      description = "Timer for triggering BURP client and start a backup";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnCalendar = cfg.client.frequency;
+        Unit = "burp.service";
+      };
+    };
+
+    systemd.services.burp = mkIf cfg.client.enable {
+      description = "BURP client";
+      after = [ "network.target" ];
+      path = [ pkgs.burp pkgs.nettools pkgs.openssl ];
+
+      preStart = ''
+        if [ ! -d "${libDir}" ]; then
+          mkdir -m 0755 -p ${libDir}
+          mkdir -m 0700 -p ${cfg.client.ca_csr_dir}
+
+          cp ${burp_conf} ${libDir}/burp.conf
+          ${pkgs.burp}/bin/burp -c ${libDir}/burp.conf -g
+        fi
+      '';
+
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.burp}/bin/burp -c ${libDir}/burp.conf -a t";
+      };
+    };
+  };
+}
