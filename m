From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Make literal expressions meaningful outside of their context
Date: Sun, 20 Dec 2026 22:13:07 +0000
Message-ID: <605240.patch.362bd5ca7966@nixpkgs.nixlore.dev>
In-Reply-To: <605240@nixpkgs.nixlore.dev>
References: <605240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605240/commits/362bd5ca7966b0de52deba074aa7b6bdb02cbbe9
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add `builtins.` or `lib.` in front of function calls
- Add `pkgs.` in front of packages
- Replace local configuration reference with relevant `config.` reference
- Avoid extra newline at the end of expressions
- Wrap in literalExpression where necessary
- Fix wrongly escaped dollar signs

This does _not_ the following expressions:

- `services.grafana.settings.paths.plugins` is too complex to expand fully.
  It might be possible to simplify it by doing the link farming in the
  config rather than in `options`.
- I've skipped where a default is a full file, rather than the contents of
  the file. It might be possible to simplify these by defaulting to the
  _contents_ rather than the actual file.
- `hardware.facter.detected.dhcp.interfaces` is too complex to expand
  fully.
- I'm not sure how to fix `services.librenms.phpOptions`, so I've
  [reported it separately][1]
- `services.cfssl` is maintainerless and broken, so I've [reported it][2]

[1]: https://github.com/NixOS/nixpkgs/issues/605202
[2]: https://github.com/NixOS/nixpkgs/issues/605208
---
 nixos/modules/config/users-groups.nix         |  2 +-
 nixos/modules/hardware/device-tree.nix        |  2 +-
 nixos/modules/hardware/video/nvidia.nix       |  2 +-
 nixos/modules/programs/captive-browser.nix    |  4 +--
 nixos/modules/programs/rust-motd.nix          |  2 +-
 nixos/modules/programs/wayland/hyprland.nix   |  2 +-
 nixos/modules/services/audio/navidrome.nix    |  4 +--
 .../services/backup/postgresql-backup.nix     |  2 +-
 nixos/modules/services/databases/lldap.nix    |  6 ++---
 .../modules/services/hardware/buffyboard.nix  |  2 +-
 .../home-automation/home-assistant.nix        |  4 +--
 nixos/modules/services/logging/logrotate.nix  |  2 +-
 nixos/modules/services/mail/dovecot.nix       |  2 +-
 nixos/modules/services/mail/public-inbox.nix  |  2 +-
 nixos/modules/services/mail/tlsrpt.nix        |  6 ++---
 nixos/modules/services/matrix/synapse.nix     |  2 +-
 nixos/modules/services/misc/apache-kafka.nix  |  2 +-
 nixos/modules/services/misc/forgejo.nix       |  6 ++++-
 nixos/modules/services/misc/gitea.nix         |  2 +-
 .../misc/gitlab/container-registry.nix        |  2 +-
 nixos/modules/services/misc/heisenbridge.nix  |  2 +-
 nixos/modules/services/misc/inventree.nix     |  2 +-
 nixos/modules/services/misc/jellyfin.nix      |  4 +--
 nixos/modules/services/misc/weechat.nix       |  4 +--
 .../monitoring/amazon-cloudwatch-agent.nix    |  4 +--
 .../modules/services/monitoring/collectd.nix  |  6 ++---
 .../services/monitoring/fluent-bit.nix        |  2 +-
 nixos/modules/services/monitoring/grafana.nix |  6 ++---
 nixos/modules/services/monitoring/netdata.nix |  2 +-
 .../services/monitoring/zabbix-agent.nix      |  8 +++---
 .../services/monitoring/zabbix-proxy.nix      |  8 +++---
 .../services/monitoring/zabbix-server.nix     |  8 +++---
 .../network-filesystems/openafs/client.nix    |  2 +-
 .../services/networking/adguardhome.nix       |  4 +--
 nixos/modules/services/networking/coturn.nix  |  4 +--
 nixos/modules/services/networking/dnsmasq.nix |  4 +--
 .../networking/firefox-syncserver.nix         |  2 +-
 .../services/networking/hickory-dns.nix       | 10 +++++++-
 nixos/modules/services/networking/livekit.nix |  2 +-
 nixos/modules/services/networking/nebula.nix  |  4 +--
 nixos/modules/services/networking/netbird.nix |  2 +-
 .../networking/netbird/management.nix         | 10 ++++----
 .../modules/services/networking/pangolin.nix  |  2 +-
 .../services/networking/portmaster.nix        |  2 +-
 .../services/networking/sabnzbd/default.nix   |  6 ++---
 .../modules/services/networking/ssh/sshd.nix  |  4 +--
 nixos/modules/services/networking/unifi.nix   |  2 +-
 nixos/modules/services/networking/vsftpd.nix  |  2 +-
 .../services/networking/wpa_supplicant.nix    |  2 +-
 nixos/modules/services/security/aesmd.nix     |  4 +--
 .../modules/services/security/hockeypuck.nix  | 10 ++++----
 nixos/modules/services/security/kanidm.nix    |  2 +-
 .../modules/services/security/opensnitch.nix  |  2 +-
 nixos/modules/services/security/reaction.nix  |  2 +-
 nixos/modules/services/security/vault.nix     |  2 +-
 nixos/modules/services/system/bootvine.nix    |  5 ++--
 nixos/modules/services/torrent/cross-seed.nix |  2 +-
 nixos/modules/services/web-apps/actual.nix    |  4 +--
 nixos/modules/services/web-apps/agorakit.nix  |  9 ++++++-
 nixos/modules/services/web-apps/bluemap.nix   |  6 ++---
 nixos/modules/services/web-apps/bookorbit.nix |  2 +-
 nixos/modules/services/web-apps/dashy.nix     |  8 +++---
 nixos/modules/services/web-apps/grimmory.nix  |  6 ++---
 .../services/web-apps/lasuite-docs.nix        | 13 +++++-----
 .../services/web-apps/lasuite-drive.nix       |  2 +-
 .../services/web-apps/lasuite-meet.nix        |  6 ++---
 nixos/modules/services/web-apps/mediawiki.nix | 25 ++++++++++++++++---
 nixos/modules/services/web-apps/monica.nix    |  2 +-
 .../modules/services/web-apps/sillytavern.nix |  2 +-
 nixos/modules/services/web-apps/snipe-it.nix  |  2 +-
 .../services/web-apps/tranquil-pds.nix        |  4 +--
 .../services/web-servers/caddy/default.nix    |  6 +++--
 .../system/boot/loader/limine/limine.nix      |  4 +--
 nixos/modules/virtualisation/qemu-vm.nix      | 18 ++++++-------
 .../editors/neovim/plugin-submodule.nix       |  2 +-
 pkgs/by-name/tr/treefmt/modules/options.nix   |  2 +-
 76 files changed, 181 insertions(+), 149 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c1eeb8c74c87..09e39b5b619a 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -376,7 +376,7 @@ let
         hashedPasswordFile = mkOption {
           type = with types; nullOr str;
           default = config.passwordFile;
-          defaultText = literalExpression "null";
+          defaultText = literalExpression "config.users.users.\${name}.passwordFile";
           description = ''
             The full path to a file that contains the hash of the user's
             password. The password file is read on each system activation. The
diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 3ba99cefcb20..106b9ceb495e 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -167,7 +167,7 @@ in
 
       dtbSource = lib.mkOption {
         default = "${cfg.kernelPackage}/dtbs";
-        defaultText = lib.literalExpression "\${cfg.kernelPackage}/dtbs";
+        defaultText = lib.literalExpression "\${config.hardware.deviceTree.kernelPackage}/dtbs";
         type = lib.types.path;
         description = ''
           Path to dtb directory that overlays and other processing will be applied to. Uses
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 32bb250da94e..98c99e30aa11 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -208,7 +208,7 @@ in
         ''
         // {
           default = lib.versionAtLeast cfg.package.version "535";
-          defaultText = lib.literalExpression "lib.versionAtLeast cfg.package.version \"535\"";
+          defaultText = lib.literalExpression "lib.versionAtLeast config.hardware.nvidia.package.version \"535\"";
         };
 
       prime.nvidiaBusId = lib.mkOption {
diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 71f97d752778..7df9d5bf69a4 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -127,8 +127,8 @@ in
         type = types.bool;
         description = ''
           Binds `captive-browser` to the network interface declared in
-          `cfg.interface`. This can be used to avoid collisions
-          with private subnets.
+          `config.programs.captive-browser.interface`. This can be used to avoid
+          collisions with private subnets.
         '';
       };
     };
diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index 40ff445a2f5e..fcdf3c32206f 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -55,7 +55,7 @@ in
     order = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = builtins.attrNames cfg.settings;
-      defaultText = lib.literalExpression "attrNames cfg.settings";
+      defaultText = lib.literalExpression "builtins.attrNames config.programs.rust-motd.settings";
       description = ''
         The order of the sections in [](#opt-programs.rust-motd.settings).
         By default they are ordered alphabetically.
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index d15c6e373881..c74c47c0d001 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -68,7 +68,7 @@ in
 
     systemd.setPath.enable = lib.mkEnableOption null // {
       default = lib.versionOlder cfg.package.version "0.41.2";
-      defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
+      defaultText = lib.literalExpression ''lib.versionOlder config.programs.hyprland.package.version "0.41.2"'';
       example = false;
       description = ''
         Set environment path of systemd to include the current system's bin directory.
diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 90140e1ad274..223e98897af1 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -81,9 +81,7 @@ in
         type = package;
         readOnly = true;
         default = cfg.package.withPlugins cfg.withPlugins;
-        defaultText = literalExpression ''
-          cfg.package.withPlugins cfg.withPlugins;
-        '';
+        defaultText = literalExpression "config.services.navidrome.package.withPlugins config.services.navidrome.withPlugins";
         description = "The final navidrome package including all selected plugins.";
       };
 
diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 3b12d0fc65e5..1935dc261658 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -94,7 +94,7 @@ in
 
       backupAll = lib.mkOption {
         default = cfg.databases == [ ];
-        defaultText = lib.literalExpression "services.postgresqlBackup.databases == []";
+        defaultText = lib.literalExpression "config.services.postgresqlBackup.databases == []";
         type = lib.types.bool;
         description = ''
           Backup all databases using pg_dumpall.
diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index 73768daa0459..c28a54f6ee14 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -124,11 +124,11 @@ in
             defaultText = lib.literalExpression ''
               if config.services.lldap.database.createLocally
               then
-                if cfg.database.type == "sqlite"
+                if config.services.lldap.database.type == "sqlite"
                 then "sqlite://./users.db?mode=rwc"
-                else if cfg.database.type == "postgresql"
+                else if config.services.lldap.database.type == "postgresql"
                 then "postgresql:///lldap?host=/run/postgresql"
-                else if cfg.database.type == "mariadb"
+                else if config.services.lldap.database.type == "mariadb"
                 then "mysql://lldap@localhost/lldap?socket=/run/mysqld/mysqld.sock"
               else null
             '';
diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
index 545e72edc8da..501be11ac5e4 100644
--- a/nixos/modules/services/hardware/buffyboard.nix
+++ b/nixos/modules/services/hardware/buffyboard.nix
@@ -49,7 +49,7 @@ in
       configFile = mkOption {
         type = lib.types.path;
         default = ini.generate "buffyboard.conf" (lib.filterAttrsRecursive (_: v: v != null) cfg.settings);
-        defaultText = lib.literalExpression ''ini.generate "buffyboard.conf" cfg.settings'';
+        defaultText = lib.literalExpression ''ini.generate "buffyboard.conf" (lib.filterAttrsRecursive (_: v: v != null) config.services.buffyboard.settings)'';
         description = ''
           Path to an INI format configuration file to provide Buffyboard.
           By default, this is generated from whatever you've set in `settings`.
diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index d7adc725c4a5..af015413b3ea 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -608,7 +608,7 @@ in
                   else
                     null;
                 defaultText = literalExpression ''
-                  if cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null then {
+                  if config.services.home-assistant.lovelaceConfig != null || config.services.home-assistant.lovelaceConfigFile != null then {
                     mode = "yaml";
                     filename = "ui-lovelace.yaml";
                     title = "Overview";
@@ -636,7 +636,7 @@ in
                 );
                 default = if cfg.customLovelaceModules != [ ] then "yaml" else null;
                 defaultText = literalExpression ''
-                  if cfg.customLovelaceModules != [ ] then "yaml" else null
+                  if config.services.home-assistant.customLovelaceModules != [ ] then "yaml" else null
                 '';
                 description = ''
                   Set to `"yaml"` to load Lovelace resources from YAML configuration,
diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index 14e70998c90e..6e1b334b3c37 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -152,7 +152,7 @@ in
     services.logrotate = {
       enable = lib.mkEnableOption "the logrotate systemd service" // {
         default = lib.foldr (n: a: a || n.enable) false (lib.attrValues cfg.settings);
-        defaultText = lib.literalExpression "cfg.settings != {}";
+        defaultText = lib.literalExpression "lib.foldr (n: a: a || n.enable) false (lib.attrValues config.services.logrotate.settings)";
       };
 
       allowNetworking = lib.mkEnableOption "network access for logrotate";
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index b4cf0c4a2fc5..99a635cddf14 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -499,7 +499,7 @@ in
 
                     failure_show_msg = mkOption {
                       default = if isPre24 then null else cfg.showPAMFailure;
-                      defaultText = literalExpression "if isPre24 then null else config.services.dovecot2.showPAMFailure";
+                      defaultText = literalExpression "if (lib.versionOlder config.services.dovecot2.package.version \"2.4\") then null else config.services.dovecot2.showPAMFailure";
                       description = ''
                         Replace the default "Authentication failed" reply with PAM's failure.
 
diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 1ae773c35bcd..a1ba200af941 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -261,7 +261,7 @@ in
     spamAssassinRules = mkOption {
       type = with types; nullOr path;
       default = "${cfg.package.sa_config}/user/.spamassassin/user_prefs";
-      defaultText = literalExpression "\${cfg.package.sa_config}/user/.spamassassin/user_prefs";
+      defaultText = literalExpression "\${config.services.public-inbox.package.sa_config}/user/.spamassassin/user_prefs";
       description = "SpamAssassin configuration specific to public-inbox.";
     };
     settings = mkOption {
diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
index 76ba800ee6c3..93ba8c4eeab7 100644
--- a/nixos/modules/services/mail/tlsrpt.nix
+++ b/nixos/modules/services/mail/tlsrpt.nix
@@ -183,9 +183,7 @@ in
             fetchers = mkOption {
               type = types.str;
               default = lib.getExe' cfg.package "tlsrpt-fetcher";
-              defaultText = lib.literalExpression ''
-                lib.getExe' cfg.package "tlsrpt-fetcher"
-              '';
+              defaultText = lib.literalExpression ''lib.getExe' config.services.tlsrpt.package "tlsrpt-fetcher"'';
               description = ''
                 Comma-separated list of fetcher programs that retrieve collectd data.
               '';
@@ -249,7 +247,7 @@ in
                   null;
               defaultText = lib.literalExpression ''
                 if config.services.postfix.enable && config.services.postfix.setSendmail then
-                  "/run/wrappers/bin/sendmail -i -t -f $${cfg.reportd.settings.sender_address}"
+                  "/run/wrappers/bin/sendmail -i -t -f ''${config.services.tlsrpt.reportd.settings.sender_address}"
                 else
                   null
               '';
diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 6ffdfb11b2bb..7c351a420abe 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1012,7 +1012,7 @@ in
                     {
                       sqlite3 = null;
                       psycopg2 = "matrix-synapse";
-                    }.''${cfg.settings.database.name};
+                    }.''${config.services.matrix-synapse.settings.database.name};
                   '';
                   description = ''
                     Username to connect with psycopg2, set to null
diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
index acb3c17354cc..2d33f05df850 100644
--- a/nixos/modules/services/misc/apache-kafka.nix
+++ b/nixos/modules/services/misc/apache-kafka.nix
@@ -109,7 +109,7 @@ in
       description = "Kafka log4j property configuration file path";
       type = lib.types.path;
       default = pkgs.writeText "log4j.properties" cfg.log4jProperties;
-      defaultText = ''pkgs.writeText "log4j.properties" cfg.log4jProperties'';
+      defaultText = lib.literalExpression ''pkgs.writeText "log4j.properties" config.services.apache-kafka.log4jProperties'';
     };
 
     formatLogDirs = lib.mkOption {
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 5252b16d6099..754b8a62715e 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -393,7 +393,11 @@ in
                     "/run/forgejo/forgejo.sock"
                   else
                     "0.0.0.0";
-                defaultText = literalExpression ''if lib.hasSuffix "+unix" cfg.settings.server.PROTOCOL then "/run/forgejo/forgejo.sock" else "0.0.0.0"'';
+                defaultText = literalExpression ''
+                  if lib.hasSuffix "+unix" config.services.forgejo.settings.server.PROTOCOL then
+                    "/run/forgejo/forgejo.sock"
+                  else
+                    "0.0.0.0"'';
                 description = "Listen address. Must be a path when using a unix socket.";
               };
 
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 8579d151ac8f..df22f85016f5 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -496,7 +496,7 @@ in
                   type = types.either types.str types.path;
                   default =
                     if lib.hasSuffix "+unix" cfg.settings.server.PROTOCOL then "/run/gitea/gitea.sock" else "0.0.0.0";
-                  defaultText = literalExpression ''if lib.hasSuffix "+unix" cfg.settings.server.PROTOCOL then "/run/gitea/gitea.sock" else "0.0.0.0"'';
+                  defaultText = literalExpression ''if lib.hasSuffix "+unix" config.services.gitea.settings.server.PROTOCOL then "/run/gitea/gitea.sock" else "0.0.0.0"'';
                   description = "Listen address. Must be a path when using a unix socket.";
                 };
 
diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
index 94649f3d2d49..6bb4de9f8ce4 100644
--- a/nixos/modules/services/misc/gitlab/container-registry.nix
+++ b/nixos/modules/services/misc/gitlab/container-registry.nix
@@ -168,7 +168,7 @@ in
               defaultText = lib.literalExpression ''
                 "http''${
                   lib.optionalString (config.services.gitlab.https == true) "s"
-                }://''${cfg.host}/jwt/auth"
+                }://''${config.services.gitlab.registry.host}/jwt/auth"
               '';
             };
             service = lib.mkOption {
diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
index 3abdac1faeaa..809a6b3a3493 100644
--- a/nixos/modules/services/misc/heisenbridge.nix
+++ b/nixos/modules/services/misc/heisenbridge.nix
@@ -45,7 +45,7 @@ in
       '';
       example = "https://matrix.example.org";
       default = "http://${cfg.address}:${toString cfg.port}";
-      defaultText = "http://$${cfg.address}:$${toString cfg.port}";
+      defaultText = "http://\${config.services.heisenbridge.address}:\${toString config.services.heisenbridge.port}";
     };
 
     address = lib.mkOption {
diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
index 70d386e96063..9225fbbcebf7 100644
--- a/nixos/modules/services/misc/inventree.nix
+++ b/nixos/modules/services/misc/inventree.nix
@@ -67,7 +67,7 @@ in
     secretKeyFile = lib.mkOption {
       type = lib.types.path;
       default = "${cfg.dataDir}/secret_key.txt";
-      defaultText = lib.literalExpression ''"''${cfg.dataDir}/secret_key.txt"'';
+      defaultText = lib.literalExpression ''"''${config.services.inventree.dataDir}/secret_key.txt"'';
       example = "/run/keys/inventree-secret-key";
       description = ''
         Path to a file containing the secret key
diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..af0af8b1f2c2 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -119,7 +119,7 @@ in
       configDir = mkOption {
         type = path;
         default = "${cfg.dataDir}/config";
-        defaultText = literalExpression ''"''${cfg.dataDir}/config"'';
+        defaultText = literalExpression ''"''${config.services.jellyfin.dataDir}/config"'';
         description = ''
           Directory containing the server configuration files,
           passed with `--configdir` see [configuration-directory](https://jellyfin.org/docs/general/administration/configuration/#configuration-directory)
@@ -138,7 +138,7 @@ in
       logDir = mkOption {
         type = path;
         default = "${cfg.dataDir}/log";
-        defaultText = literalExpression ''"''${cfg.dataDir}/log"'';
+        defaultText = literalExpression ''"''${config.services.jellyfin.dataDir}/log"'';
         description = ''
           Directory where the Jellyfin logs will be stored,
           passed with `--logdir` see [#log-directory](https://jellyfin.org/docs/general/administration/configuration/#log-directory)
diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index f4607cf3fa8c..cbd5132e9100 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -31,8 +31,8 @@ in
       description = "Binary to execute.";
       default =
         if (!cfg.headless) then "${cfg.package}/bin/weechat" else "${cfg.package}/bin/weechat-headless";
-      defaultText = lib.literalExpression ''"''${cfg.package}/bin/weechat"'';
-      example = lib.literalExpression ''"''${cfg.package}/bin/weechat-headless"'';
+      defaultText = lib.literalExpression ''if (!config.services.weechat.headless) then "''${config.services.weechat.package}/bin/weechat" else "''${config.services.weechat.package}/bin/weechat-headless"'';
+      example = lib.literalExpression ''"''${config.services.weechat.package}/bin/weechat-headless"'';
     };
 
     headless = lib.mkOption {
diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
index d8855e1b9b2e..f824015e9604 100644
--- a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
+++ b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
@@ -25,7 +25,7 @@ in
     commonConfigurationFile = lib.mkOption {
       type = lib.types.path;
       default = tomlFormat.generate "common-config.toml" cfg.commonConfiguration;
-      defaultText = lib.literalExpression ''tomlFormat.generate "common-config.toml" cfg.commonConfiguration'';
+      defaultText = lib.literalExpression ''tomlFormat.generate "common-config.toml" config.services.amazon-cloudwatch-agent.commonConfiguration'';
       description = ''
         Amazon CloudWatch Agent common configuration. See
         <https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/install-CloudWatch-Agent-commandline-fleet.html#CloudWatch-Agent-profile-instance-first>
@@ -63,7 +63,7 @@ in
     configurationFile = lib.mkOption {
       type = lib.types.path;
       default = jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration;
-      defaultText = lib.literalExpression ''jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration'';
+      defaultText = lib.literalExpression ''jsonFormat.generate "amazon-cloudwatch-agent.json" config.services.amazon-cloudwatch-agent.configuration'';
       description = ''
         Amazon CloudWatch Agent configuration file. See
         <https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Agent-Configuration-File-Details.html>
diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
index a80f7dfafaa8..0f2f610c4945 100644
--- a/nixos/modules/services/monitoring/collectd.nix
+++ b/nixos/modules/services/monitoring/collectd.nix
@@ -51,11 +51,11 @@ in
       default = minimalPackage;
       defaultText = lib.literalExpression ''
         if config.services.collectd.buildMinimalPackage then
-          cfg.package.override {
-            enabledPlugins = [ "syslog" ] ++ builtins.attrNames cfg.plugins;
+          config.services.collectd.package.override {
+            enabledPlugins = [ "syslog" ] ++ builtins.attrNames config.services.collectd.plugins;
           }
         else
-          cfg.package
+          config.services.collectd.package
       '';
       description = "The final package being used after applying plugins and minimalPackage.";
     };
diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
index 1766825e3fa6..d67f1bdb3465 100644
--- a/nixos/modules/services/monitoring/fluent-bit.nix
+++ b/nixos/modules/services/monitoring/fluent-bit.nix
@@ -17,7 +17,7 @@ in
     configurationFile = lib.mkOption {
       type = lib.types.path;
       default = yamlFormat.generate "fluent-bit.yaml" cfg.settings;
-      defaultText = lib.literalExpression ''yamlFormat.generate "fluent-bit.yaml" cfg.settings'';
+      defaultText = lib.literalExpression ''yamlFormat.generate "fluent-bit.yaml" config.services.fluent-bit.settings'';
       description = ''
         Fluent Bit configuration. See
         <https://docs.fluentbit.io/manual/administration/configuring-fluent-bit/yaml>
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 8cc904869e24..6d0e2a3512fb 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -461,7 +461,7 @@ in
             plugins = mkOption {
               description = "Directory where grafana will automatically scan and look for plugins";
               default = if (cfg.declarativePlugins == null) then "${cfg.dataDir}/plugins" else declarativePlugins;
-              defaultText = literalExpression "if (cfg.declarativePlugins == null) then \"\${cfg.dataDir}/plugins\" else declarativePlugins";
+              defaultText = literalExpression "if (config.services.grafana.declarativePlugins == null) then \"\${config.services.grafana.dataDir}/plugins\" else [combination of config.services.grafana.declarativePlugins]";
               type = types.path;
             };
 
@@ -1301,7 +1301,7 @@ in
                 The check itself will not prompt any auto-updates of the plugin, nor will it send any sensitive information.
               '';
               default = cfg.declarativePlugins == null;
-              defaultText = literalExpression "cfg.declarativePlugins == null";
+              defaultText = literalExpression "config.services.grafana.declarativePlugins == null";
               type = types.bool;
             };
 
@@ -1319,7 +1319,7 @@ in
                 This component causes issues with `declarativePlugins` and is disabled by default if those are used.
               '';
               default = cfg.declarativePlugins != null;
-              defaultText = literalExpression "cfg.declarativePlugins != null";
+              defaultText = literalExpression "config.services.grafana.declarativePlugins != null";
               type = types.bool;
             };
           };
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 21ead9985f26..1cf8b065c815 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -166,7 +166,7 @@ in
           :::
 
           ::: {.note}
-          `cfg.package` must be built with `withNdsudo = true`
+          `config.services.netdata.package` must be built with `withNdsudo = true`
           :::
         '';
         example = lib.literalExpression ''
diff --git a/nixos/modules/services/monitoring/zabbix-agent.nix b/nixos/modules/services/monitoring/zabbix-agent.nix
index ebfb12867e35..06f86e46dc24 100644
--- a/nixos/modules/services/monitoring/zabbix-agent.nix
+++ b/nixos/modules/services/monitoring/zabbix-agent.nix
@@ -72,10 +72,10 @@ in
         example = literalExpression ''
           {
             "dummy.so" = pkgs.stdenv.mkDerivation {
-              name = "zabbix-dummy-module-''${cfg.package.version}";
-              src = cfg.package.src;
-              buildInputs = [ cfg.package ];
-              sourceRoot = "zabbix-''${cfg.package.version}/src/modules/dummy";
+              name = "zabbix-dummy-module-''${config.services.zabbixAgent.package.version}";
+              src = config.services.zabbixAgent.package.src;
+              buildInputs = [ config.services.zabbixAgent.package ];
+              sourceRoot = "zabbix-''${config.services.zabbixAgent.package.version}/src/modules/dummy";
               installPhase = '''
                 mkdir -p $out/lib
                 cp dummy.so $out/lib/
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 6f1c8f87dbbf..a253dcc01c7e 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -108,10 +108,10 @@ in
         example = literalExpression ''
           {
             "dummy.so" = pkgs.stdenv.mkDerivation {
-              name = "zabbix-dummy-module-''${cfg.package.version}";
-              src = cfg.package.src;
-              buildInputs = [ cfg.package ];
-              sourceRoot = "zabbix-''${cfg.package.version}/src/modules/dummy";
+              name = "zabbix-dummy-module-''${config.services.zabbixProxy.package.version}";
+              src = config.services.zabbixProxy.package.src;
+              buildInputs = [ config.services.zabbixProxy.package ];
+              sourceRoot = "zabbix-''${config.services.zabbixProxy.package.version}/src/modules/dummy";
               installPhase = '''
                 mkdir -p $out/lib
                 cp dummy.so $out/lib/
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index e4f4e3b82930..25ae1ed04307 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -105,10 +105,10 @@ in
         example = literalExpression ''
           {
             "dummy.so" = pkgs.stdenv.mkDerivation {
-              name = "zabbix-dummy-module-''${cfg.package.version}";
-              src = cfg.package.src;
-              buildInputs = [ cfg.package ];
-              sourceRoot = "zabbix-''${cfg.package.version}/src/modules/dummy";
+              name = "zabbix-dummy-module-''${config.services.zabbixServer.package.version}";
+              src = config.services.zabbixServer.package.src;
+              buildInputs = [ config.services.zabbixServer.package ];
+              sourceRoot = "zabbix-''${config.services.zabbixServer.package.version}/src/modules/dummy";
               installPhase = '''
                 mkdir -p $out/lib
                 cp dummy.so $out/lib/
diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 5eed8d2a2740..85dc1f620aaa 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -198,7 +198,7 @@ in
         };
         programs = mkOption {
           default = getBin pkgs.openafs;
-          defaultText = literalExpression "getBin pkgs.openafs";
+          defaultText = literalExpression "lib.getBin pkgs.openafs";
           type = types.package;
           description = "OpenAFS programs package. MUST match the kernel module package!";
         };
diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 01fa8b0226e7..bd364b063935 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -99,11 +99,11 @@ in
         options = {
           schema_version = lib.mkOption {
             default = cfg.package.schema_version;
-            defaultText = lib.literalExpression "cfg.package.schema_version";
+            defaultText = lib.literalExpression "config.services.adguardhome.package.schema_version";
             type = int;
             description = ''
               Schema version for the configuration.
-              Defaults to the `schema_version` supplied by `cfg.package`.
+              Defaults to the `schema_version` supplied by `config.services.adguardhome.package`.
             '';
           };
 
diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 1786aa530f02..6e06018130a0 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -76,7 +76,7 @@ in
       alt-listening-port = lib.mkOption {
         type = lib.types.port;
         default = cfg.listening-port + 1;
-        defaultText = lib.literalExpression "listening-port + 1";
+        defaultText = lib.literalExpression "config.services.coturn.listening-port + 1";
         description = ''
           Alternative listening port for UDP and TCP listeners;
           default (or zero) value means "listening port plus one".
@@ -91,7 +91,7 @@ in
       alt-tls-listening-port = lib.mkOption {
         type = lib.types.port;
         default = cfg.tls-listening-port + 1;
-        defaultText = lib.literalExpression "tls-listening-port + 1";
+        defaultText = lib.literalExpression "config.services.coturn.tls-listening-port + 1";
         description = ''
           Alternative listening port for TLS and DTLS protocols.
         '';
diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index d2a32b77b161..2b7ee47f7550 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -103,8 +103,8 @@ in
 
               {
                 dhcp-leasefile = "${stateDir}/dnsmasq.leases";
-                conf-file = optional cfg.resolveLocalQueries "/etc/dnsmasq-conf.conf";
-                resolv-file = optional cfg.resolveLocalQueries "/etc/dnsmasq-resolv.conf";
+                conf-file = lib.optional config.services.dnsmasq.resolveLocalQueries "/etc/dnsmasq-conf.conf";
+                resolv-file = lib.optional config.services.dnsmasq.resolveLocalQueries "/etc/dnsmasq-resolv.conf";
               }
         '';
         example = lib.literalExpression ''
diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
index f36bbd8da4a0..f948ef5ba288 100644
--- a/nixos/modules/services/networking/firefox-syncserver.nix
+++ b/nixos/modules/services/networking/firefox-syncserver.nix
@@ -274,7 +274,7 @@ in
           type = lib.types.str;
           default = "${if cfg.singleNode.enableTLS then "https" else "http"}://${cfg.singleNode.hostname}";
           defaultText = lib.literalExpression ''
-            ''${if cfg.singleNode.enableTLS then "https" else "http"}://''${config.${opt.singleNode.hostname}}
+            ''${if config.services.firefox-syncserver.singleNode.enableTLS then "https" else "http"}://''${config.${opt.singleNode.hostname}}
           '';
           description = ''
             URL of the host. If you are not using the automatic webserver proxy setup you will have
diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
index 67be85bf994a..46a8ff24273b 100644
--- a/nixos/modules/services/networking/hickory-dns.nix
+++ b/nixos/modules/services/networking/hickory-dns.nix
@@ -113,7 +113,15 @@ in
           ) (lib.filterAttrsRecursive (_: v: v != null) cfg.settings)
         );
         defaultText = lib.literalExpression ''
-          let toml = pkgs.formats.toml { }; in toml.generate "hickory-dns.toml" cfg.settings
+          toml.generate "hickory-dns.toml" (
+            lib.mapAttrs (
+              _: v:
+              if builtins.isList v then
+                map (v: if builtins.isAttrs v then lib.filterAttrs (_: v: v != null) v else v) v
+              else
+                v
+            ) (lib.filterAttrsRecursive (_: v: v != null) config.services.hickory-dns.settings)
+          )
         '';
         description = ''
           Path to an existing toml file to configure hickory-dns with.
diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
index ec7cc212c82a..72a14d8262d9 100644
--- a/nixos/modules/services/networking/livekit.nix
+++ b/nixos/modules/services/networking/livekit.nix
@@ -77,7 +77,7 @@ in
             address = lib.mkOption {
               type = with lib.types; nullOr str;
               default = if isLocallyDistributed then "${cfg.redis.host}:${toString cfg.redis.port}" else null;
-              defaultText = lib.literalExpression "Local Redis host/port when a local ingress component is enabled else null";
+              defaultText = lib.literalExpression "if config.services.livekit.ingress.enable then \"\${config.services.livekit.redis.host}:\${toString config.services.livekit.redis.port}\" else null";
               example = "redis.example.com:6379";
               description = "Host and port used to connect to a redis instance.";
             };
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 818e98b7419f..9183b253cc9f 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -217,7 +217,7 @@ in
                 listen.udpOffloads = lib.mkOption {
                   type = lib.types.nullOr lib.types.bool;
                   default = defaultOffload cfg.networks.${name};
-                  defaultText = "true if cfg.package is at least 1.12, else null";
+                  defaultText = lib.literalExpression ''if lib.versionAtLeast cfg.networks.''${name}.package.version "1.12.0" then true else null'';
                   description = ''
                     Enables UDP Generic Segmentation Offload (GSO, Linux kernel 4.18+)
                     and Generic Receive Offload (GRO) on the UDP socket(s).
@@ -243,7 +243,7 @@ in
                 tun.useOffloads = lib.mkOption {
                   type = lib.types.nullOr lib.types.bool;
                   default = defaultOffload cfg.networks.${name};
-                  defaultText = "true if cfg.package is at least 1.12, else null";
+                  defaultText = lib.literalExpression ''if lib.versionAtLeast cfg.networks.''${name}.package.version "1.12.0" then true else null'';
                   description = ''
                     Enable segment offloading on the tun device.
                     Supported from Nebula 1.12, where it defaults to true. null means unset.
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..92c4e9becb76 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -298,7 +298,7 @@ in
               ui.enable = mkOption {
                 type = bool;
                 default = nixosConfig.services.netbird.ui.enable;
-                defaultText = literalExpression "client.ui.enable";
+                defaultText = literalExpression "config.services.netbird.ui.enable";
                 description = ''
                   Controls presence of `netbird-ui` wrapper for this NetBird client.
                 '';
diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
index 8d65e2e20aa6..836052449c13 100644
--- a/nixos/modules/services/networking/netbird/management.nix
+++ b/nixos/modules/services/networking/netbird/management.nix
@@ -224,7 +224,7 @@ in
           Stuns = [
             {
               Proto = "udp";
-              URI = "stun:''${cfg.turnDomain}:3478";
+              URI = "stun:''${config.services.netbird.server.management.turnDomain}:3478";
               Username = "";
               Password = null;
             }
@@ -234,7 +234,7 @@ in
             Turns = [
               {
                 Proto = "udp";
-                URI = "turn:''${cfg.turnDomain}:3478";
+                URI = "turn:''${config.services.netbird.server.management.turnDomain}:3478";
                 Username = "netbird";
                 Password = "netbird";
               }
@@ -247,7 +247,7 @@ in
 
           Signal = {
             Proto = "https";
-            URI = "''${cfg.domain}:443";
+            URI = "''${config.services.netbird.server.management.domain}:443";
             Username = "";
             Password = null;
           };
@@ -263,9 +263,9 @@ in
           StoreConfig = { Engine = "sqlite"; };
 
           HttpConfig = {
-            Address = "127.0.0.1:''${toString cfg.port}";
+            Address = "127.0.0.1:''${toString config.services.netbird.server.management.port}";
             IdpSignKeyRefreshEnabled = true;
-            OIDCConfigEndpoint = cfg.oidcConfigEndpoint;
+            OIDCConfigEndpoint = config.services.netbird.server.management.oidcConfigEndpoint;
           };
 
           IdpManagerConfig = {
diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index c0f905c19342..b39692846525 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -67,7 +67,7 @@ in
           {
             app.dashboard_url = "https://''${config.services.pangolin.dashboardDomain}";
             domains.domain1 = {
-              base_domain = cfg.baseDomain;
+              base_domain = config.services.pangolin.baseDomain;
               prefer_wildcard_cert = false;
             };
             server = {
diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index 94ff7e50e612..4941acf33be8 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -127,7 +127,7 @@ let
         name = mkOption {
           type = types.nullOr nonEmptyStringType;
           default = config.package.meta.mainProgram or (config.package.pname or (getName config.package));
-          defaultText = literalExpression "package.meta.mainProgram or package.pname";
+          defaultText = literalExpression "config.services.portmaster.package.meta.mainProgram or (config.services.portmaster.package.pname or (getName config.services.portmaster.package))";
           example = "nmap";
           description = ''
             Executable name. Set this to `null` and disable `strictLast` to
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 3775ba680758..4093501ce738 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -240,7 +240,7 @@ in
                 type = types.bool;
                 description = "Whether to enable HTTPS for the web UI";
                 default = cfg.settings.misc.https_cert != null;
-                defaultText = "cfg.settings.misc.https_cert != null";
+                defaultText = literalExpression "config.services.sabnzbd.settings.misc.https_cert != null";
                 example = true;
               };
               cache_limit = mkOption {
@@ -295,13 +295,13 @@ in
                   2, 'on error' -- On error
                 '';
                 default = if cfg.settings.misc.email_server != "" then "on error" else "never";
-                defaultText = ''if cfg.settings.misc.email_server != "" then "on error" else "never"'';
+                defaultText = literalExpression ''if config.services.sabnzbd.settings.misc.email_server != "" then "on error" else "never"'';
               };
               email_full = mkOption {
                 type = types.bool;
                 description = "Whether to send alerts for full disks";
                 default = cfg.settings.misc.email_server != "";
-                defaultText = ''cfg.settings.misc.email_server != ""'';
+                defaultText = literalExpression ''config.services.sabnzbd.settings.misc.email_server != ""'';
               };
               email_rss = mkOption {
                 type = types.bool;
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index fe8d1ecac28a..2989b640f83c 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -256,7 +256,7 @@ in
       package = lib.mkOption {
         type = lib.types.package;
         default = config.programs.ssh.package;
-        defaultText = lib.literalExpression "programs.ssh.package";
+        defaultText = lib.literalExpression "config.programs.ssh.package";
         description = "OpenSSH package to use for sshd.";
       };
 
@@ -414,7 +414,7 @@ in
       generateHostKeys = lib.mkOption {
         type = lib.types.bool;
         default = config.services.openssh.enable;
-        defaultText = lib.literalExpression "services.openssh.enable";
+        defaultText = lib.literalExpression "config.services.openssh.enable";
         description = ''
           Whether to generate SSH host keys.
 
diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index ff489fe5db92..a969e580dd21 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -36,7 +36,7 @@ in
     services.unifi.jrePackage = lib.mkOption {
       type = lib.types.package;
       default = cfg.unifiPackage.passthru.jrePackage or jdk25_headless;
-      defaultText = lib.literalExpression "unifiPackage.passthru.jrePackage";
+      defaultText = lib.literalExpression "config.services.unifi.unifiPackage.passthru.jrePackage";
 
       description = ''
         Which Java runtime to use.
diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index ddf9644ef5b3..415b944f2176 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -166,7 +166,7 @@ in
       userlistFile = mkOption {
         type = types.path;
         default = pkgs.writeText "userlist" (concatMapStrings (x: "${x}\n") cfg.userlist);
-        defaultText = literalExpression ''pkgs.writeText "userlist" (concatMapStrings (x: "''${x}\n") cfg.userlist)'';
+        defaultText = literalExpression ''pkgs.writeText "userlist" (concatMapStrings (x: "''${x}\n") config.services.vsftpd.userlist)'';
         description = ''
           Newline-separated list of names to be allowed/denied if {option}`userlistEnable`
           is `true`. Meaning see {option}`userlistDeny`.
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 9f6e0af18515..edef53040cc9 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -623,7 +623,7 @@ in
       dbusControlled = mkOption {
         type = types.bool;
         default = lib.length cfg.interfaces < 2;
-        defaultText = literalExpression "length config.${opt.interfaces} < 2";
+        defaultText = literalExpression "lib.length config.${opt.interfaces} < 2";
         description = ''
           Whether to enable the DBus control interface.
           This is only needed when using NetworkManager or connman.
diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 4197a11fd373..102a145ac794 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -86,9 +86,7 @@ in
             "manual"
           ]);
         default = if (cfg.settings.proxy != null) then "manual" else null;
-        defaultText = literalExpression ''
-          if (cfg.settings.proxy != null) then "manual" else null
-        '';
+        defaultText = literalExpression ''if (config.services.aesmd.settings.proxy != null) then "manual" else null'';
         example = "default";
         description = ''
           Type of proxy to use. The `default` uses the system's default proxy.
diff --git a/nixos/modules/services/security/hockeypuck.nix b/nixos/modules/services/security/hockeypuck.nix
index 2318db8edd59..7ef71f7f17a4 100644
--- a/nixos/modules/services/security/hockeypuck.nix
+++ b/nixos/modules/services/security/hockeypuck.nix
@@ -31,12 +31,12 @@ in
           hockeypuck = {
             loglevel = "INFO";
             logfile = "/var/log/hockeypuck/hockeypuck.log";
-            indexTemplate = "''${cfg.package.passthru.web}/share/templates/index.html.tmpl";
-            vindexTemplate = "''${cfg.package.passthru.web}/share/templates/index.html.tmpl";
-            statsTemplate = "''${cfg.package.passthru.web}/share/templates/stats.html.tmpl";
-            webroot = "''${cfg.package.passthru.web}/share/webroot";
+            indexTemplate = "''${config.services.hockeypuck.package.passthru.web}/share/templates/index.html.tmpl";
+            vindexTemplate = "''${config.services.hockeypuck.package.passthru.web}/share/templates/index.html.tmpl";
+            statsTemplate = "''${config.services.hockeypuck.package.passthru.web}/share/templates/stats.html.tmpl";
+            webroot = "''${config.services.hockeypuck.package.passthru.web}/share/webroot";
 
-            hkp.bind = ":''${toString cfg.port}";
+            hkp.bind = ":''${toString config.services.hockeypuck.port}";
 
             openpgp.db = {
               driver = "postgres-jsonb";
diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index f8d3000f8626..bf45c024c114 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -502,7 +502,7 @@ in
         '';
         type = types.bool;
         default = hasPrefix "https://localhost:" cfg.provision.instanceUrl;
-        defaultText = ''hasPrefix "https://localhost:" cfg.provision.instanceUrl'';
+        defaultText = ''hasPrefix "https://localhost:" config.services.kanidm.provision.instanceUrl'';
       };
 
       adminPasswordFile = mkOption {
diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
index 0631d0a1863b..1dea4c6727b9 100644
--- a/nixos/modules/services/security/opensnitch.nix
+++ b/nixos/modules/services/security/opensnitch.nix
@@ -119,7 +119,7 @@ in
                 else
                   null;
               defaultText = lib.literalExpression ''
-                if cfg.settings.ProcMonitorMethod == "ebpf" then
+                if config.services.opensnitch.settings.ProcMonitorMethod == "ebpf" then
                   "''${config.boot.kernelPackages.opensnitch-ebpf}/etc/opensnitchd"
                 else null;
               '';
diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
index 0341ae113eb8..9e5f7c5b22cd 100644
--- a/nixos/modules/services/security/reaction.nix
+++ b/nixos/modules/services/security/reaction.nix
@@ -65,7 +65,7 @@ in
                       description = "path to the plugin binary";
                       type = types.str;
                       default = "${cfg.package.plugins."reaction-plugin-${name}"}/bin/reaction-plugin-${name}";
-                      defaultText = lib.literalExpression ''''${cfg.package.plugins."reaction-plugin-${name}"}/bin/reaction-plugin-${name}'';
+                      defaultText = lib.literalExpression ''''${config.services.reaction.package.plugins."reaction-plugin-${name}"}/bin/reaction-plugin-${name}'';
                     };
                     check_root = mkOption {
                       description = "Whether reaction must check that the executable is owned by root";
diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 6ba732300579..7fba3c780a43 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -129,7 +129,7 @@ in
         default =
           if cfg.storageBackend == "file" || cfg.storageBackend == "raft" then "/var/lib/vault" else null;
         defaultText = lib.literalExpression ''
-          if config.${opt.storageBackend} == "file" || cfg.storageBackend == "raft"
+          if config.${opt.storageBackend} == "file" || config.${opt.storageBackend} == "raft"
           then "/var/lib/vault"
           else null
         '';
diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
index 59d8f2972614..c103334ed9a2 100644
--- a/nixos/modules/services/system/bootvine.nix
+++ b/nixos/modules/services/system/bootvine.nix
@@ -162,8 +162,9 @@ in
         Written to {file}`/etc/bootvine.toml`, in the real root and the
         initrd. Colours are indices into the palette of the terminal that
         bootvine draws on. `nix run nixpkgs#bootvine -- defaults --format nix`
-        prints every key with its default. The build fails if `bootvine check` rejects the
-        result (disabled if cfg.package is non-default and cross-compiling).
+        prints every key with its default. The build fails if `bootvine check`
+        rejects the result (disabled if config.services.bootvine.package is
+        non-default and cross-compiling).
       '';
     };
 
diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
index 2bf7da623370..9f1fbe94995f 100644
--- a/nixos/modules/services/torrent/cross-seed.nix
+++ b/nixos/modules/services/torrent/cross-seed.nix
@@ -107,7 +107,7 @@ in
           outputDir = mkOption {
             type = types.nullOr types.path;
             default = "${cfg.configDir}/output";
-            defaultText = "\${cfg.configDir}/output";
+            defaultText = "\${config.services.cross-seed.configDir}/output";
             description = "Directory where cross-seed will place torrent files it finds.";
           };
 
diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index 5e9bbbd1d8c4..62379fa0eddc 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -85,7 +85,7 @@ in
           serverFiles = lib.mkOption {
             type = lib.types.str;
             default = "${cfg.settings.dataDir}/server-files";
-            defaultText = "\${cfg.settings.dataDir}/server-files";
+            defaultText = "\${config.services.actual.settings.dataDir}/server-files";
             description = ''
               The server will put an account.sqlite file in this directory, which will contain the (hashed) server password, a list of all the budget files the server knows about, and the active session token (along with anything else the server may want to store in the future).
             '';
@@ -94,7 +94,7 @@ in
           userFiles = lib.mkOption {
             type = lib.types.str;
             default = "${cfg.settings.dataDir}/user-files";
-            defaultText = "\${cfg.settings.dataDir}/user-files";
+            defaultText = "\${config.services.actual.settings.dataDir}/user-files";
             description = ''
               The server will put all the budget files in this directory as binary blobs.
             '';
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 94c7b4e07e8c..1bdd0576262f 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -77,7 +77,14 @@ in
         Command example: <code>php artisan agorakit:update-url https://old.example.com https://new.example.com</code>
       '';
       default = "http${lib.optionalString tlsEnabled "s"}://${cfg.hostName}";
-      defaultText = ''http''${lib.optionalString tlsEnabled "s"}://''${cfg.hostName}'';
+      defaultText = ''
+        http''${
+          lib.optionalString (
+            config.services.agorakit.nginx.addSSL ||
+            config.services.agorakit.nginx.forceSSL ||
+            config.services.agorakit.nginx.onlySSL ||
+            config.services.agorakit.nginx.enableACME
+          ) "s"}://''${config.services.agorakit.hostName}'';
       example = "https://example.com";
       type = types.str;
     };
diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index 56ac526d2230..f3d76be402d7 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -200,14 +200,14 @@ in
       defaultText = lib.literalExpression ''
         {
           "overworld" = {
-            world = "''${cfg.defaultWorld}";
+            world = "''${config.services.bluemap.defaultWorld}";
             dimension = "minecraft:overworld";
             ambient-light = 0.1;
             cave-detection-ocean-floor = -5;
           };
 
           "nether" = {
-            world = "''${cfg.defaultWorld}";
+            world = "''${config.services.bluemap.defaultWorld}";
             dimension = "minecraft:the_nether";
             sorting = 100;
             sky-color = "#290000";
@@ -221,7 +221,7 @@ in
           };
 
           "end" = {
-            world = "''${cfg.defaultWorld}";
+            world = "''${config.services.bluemap.defaultWorld}";
             dimension = "minecraft:the_end";
             sorting = 200;
             sky-color = "#080010";
diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
index 7b6a671fe18d..4e51383d7af1 100644
--- a/nixos/modules/services/web-apps/bookorbit.nix
+++ b/nixos/modules/services/web-apps/bookorbit.nix
@@ -74,7 +74,7 @@ in
                 "postgresql:///bookorbit?host=/run/postgresql&user=bookorbit"
               else
                 "";
-            defaultText = lib.literalExpression "if cfg.createDatabaseLocally then \"postgresql:///bookorbit?host=/run/postgresql&user=bookorbit\" else \"\"";
+            defaultText = lib.literalExpression "if config.services.bookorbit.createDatabaseLocally then \"postgresql:///bookorbit?host=/run/postgresql&user=bookorbit\" else \"\"";
             description = "The URL of the postgresql database.";
           };
         };
diff --git a/nixos/modules/services/web-apps/dashy.nix b/nixos/modules/services/web-apps/dashy.nix
index 47bcab976e6d..868c8b26a469 100644
--- a/nixos/modules/services/web-apps/dashy.nix
+++ b/nixos/modules/services/web-apps/dashy.nix
@@ -53,10 +53,10 @@ in
       readOnly = true;
       default =
         if cfg.settings != { } then cfg.package.override { inherit (cfg) settings; } else cfg.package;
-      defaultText = ''
-        if cfg.settings != {}
-        then cfg.package.override {inherit (cfg) settings;}
-        else cfg.package;
+      defaultText = lib.literalExpression ''
+        if config.services.dashy.settings != {}
+        then config.services.dashy.package.override {inherit (config.services.dashy) settings;}
+        else config.services.dashy.package;
       '';
       type = package;
       description = ''
diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index 63e4ec11cf2c..e34d825619ff 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -60,7 +60,7 @@ in
     booksDir = mkOption {
       description = "Path to root directory of book library.";
       default = "${cfg.stateDir}/books";
-      defaultText = "\${cfg.stateDir}/books";
+      defaultText = literalExpression "\${config.services.grimmory.stateDir}/books";
       type = types.str;
       example = "/books";
     };
@@ -68,7 +68,7 @@ in
     bookdropDir = mkOption {
       description = "Path to directory where Grimmory watches for books to import. (`APP_BOOKDROP_FOLDER`)";
       default = "${cfg.stateDir}/bookdrop";
-      defaultText = "\${cfg.stateDir}/bookdrop";
+      defaultText = literalExpression "\${config.services.grimmory.stateDir}/bookdrop";
       type = types.str;
       example = "/bookdrop";
     };
@@ -151,7 +151,7 @@ in
     domain = mkOption {
       description = "Domain to use for the virtualhost to serve Grimmory at.";
       type = types.str;
-      example = literalExpression "grimmory.\${config.networking.domain}";
+      example = literalExpression "config.services.grimmory.\${config.networking.domain}";
     };
 
     caddy = {
diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 324b8a5e5d84..ff4ae7749ce0 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -258,14 +258,14 @@ in
             COLLABORATION_BACKEND_BASE_URL = mkOption {
               type = types.str;
               default = "https://${cfg.domain}";
-              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${config.services.lasuite-docs.domain}";
               description = "URL to the backend server base";
             };
 
             COLLABORATION_SERVER_ORIGIN = mkOption {
               type = types.str;
               default = "https://${cfg.domain}";
-              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${config.services.lasuite-docs.domain}";
               description = "Origins allowed to connect to the collaboration server";
             };
 
@@ -317,14 +317,14 @@ in
             COLLABORATION_BACKEND_BASE_URL = mkOption {
               type = types.str;
               default = "https://${cfg.domain}";
-              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${config.services.lasuite-docs.domain}";
               description = "URL to the backend server base";
             };
 
             COLLABORATION_SERVER_ORIGIN = mkOption {
               type = types.str;
               default = "https://${cfg.domain}";
-              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${config.services.lasuite-docs.domain}";
               description = "Origins allowed to connect to the collaboration server";
             };
           };
@@ -418,8 +418,7 @@ in
             type = types.str;
             default = if cfg.enableNginx then "localhost,127.0.0.1,${cfg.domain}" else "";
             defaultText = lib.literalExpression ''
-              if cfg.enableNginx then "localhost,127.0.0.1,''${cfg.domain}" else ""
-            '';
+              if config.services.lasuite-docs.enableNginx then "localhost,127.0.0.1,''${config.services.lasuite-docs.domain}" else ""'';
             description = "Comma-separated list of hosts that are able to connect to the server";
           };
 
@@ -472,7 +471,7 @@ in
 
           YHUB_API_BASE_URL = mkOption {
             default = "http://localhost:${toString cfg.yhub.settings.PORT}";
-            defaultText = lib.literalExpression "http://localhost:\${cfg.yhub.settings.PORT}";
+            defaultText = lib.literalExpression "http://localhost:\${config.services.lasuite-docs.yhub.settings.PORT}";
             type = types.str;
             description = "Internal base URL for the Y collaboration server.";
           };
diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
index bd7d17f105ca..7faa5afd77e6 100644
--- a/nixos/modules/services/web-apps/lasuite-drive.nix
+++ b/nixos/modules/services/web-apps/lasuite-drive.nix
@@ -250,7 +250,7 @@ in
               else
                 [ ];
             defaultText = lib.literalExpression ''
-              if cfg.enableNginx then [ "localhost" "127.0.0.1" cfg.domain ] else [ ]
+              if config.services.lasuite-drive.enableNginx then [ "localhost" "127.0.0.1" config.services.lasuite-drive.domain ] else [ ]
             '';
             apply = list: concatStringsSep "," list;
             description = "Comma-separated list of hosts that are able to connect to the server";
diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index ab2a8de153f5..0ebd6721e37f 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -272,7 +272,7 @@ in
             type = types.str;
             default = if cfg.enableNginx then "localhost,127.0.0.1,${cfg.domain}" else "";
             defaultText = lib.literalExpression ''
-              if cfg.enableNginx then "localhost,127.0.0.1,''${cfg.domain}" else ""
+              if config.services.lasuite-meet.enableNginx then "localhost,127.0.0.1,''${config.services.lasuite-meet.domain}" else ""
             '';
             description = "Comma-separated list of hosts that are able to connect to the server";
           };
@@ -319,8 +319,8 @@ in
             type = types.nullOr types.str;
             default = if cfg.enableNginx && cfg.livekit.enable then "http://${cfg.domain}/livekit" else null;
             defaultText = lib.literalExpression ''
-              if cfg.enableNginx && cfg.livekit.enable then
-                "http://$${cfg.domain}/livekit"
+              if config.services.lasuite-meet.enableNginx && config.services.lasuite-meet.livekit.enable then
+                "http://$${config.services.lasuite-meet.domain}/livekit"
               else
                 null
             '';
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 89fd792c3226..fc1f821e7aa9 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -316,7 +316,24 @@ in
           else
             "http://localhost";
         defaultText = ''
-          if "mediawiki uses ssl" then "{"https" else "http"}://''${cfg.hostName}" else "http://localhost";
+          if config.services.mediawiki.webserver == "apache" then
+            "''${
+              if
+                config.services.mediawiki.httpd.virtualHost.addSSL || config.services.mediawiki.httpd.virtualHost.forceSSL || config.services.mediawiki.httpd.virtualHost.onlySSL
+              then
+                "https"
+              else
+                "http"
+            }://''${config.services.mediawiki.httpd.virtualHost.hostName}"
+            else if config.services.mediawiki.webserver == "nginx" then
+            let
+              hasSSL = host: host.forceSSL || host.addSSL;
+            in
+            "''${
+              if hasSSL config.services.nginx.virtualHosts.''${config.services.mediawiki.nginx.hostName} then "https" else "http"
+              }://''${config.services.mediawiki.nginx.hostName}"
+          else
+            "http://localhost"
         '';
         example = "https://wiki.example.org";
         description = "URL of the wiki.";
@@ -350,9 +367,9 @@ in
           else
             "root@localhost";
         defaultText = literalExpression ''
-          if cfg.webserver == "apache" then
-            if cfg.httpd.virtualHost.adminAddr != null then
-              cfg.httpd.virtualHost.adminAddr
+          if config.services.mediawiki.webserver == "apache" then
+            if config.services.mediawiki.httpd.virtualHost.adminAddr != null then
+            config.services.mediawiki.httpd.virtualHost.adminAddr
             else
               config.services.httpd.adminAddr else "root@localhost"
         '';
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 2c6e55d488db..991eaaaf8e29 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -80,7 +80,7 @@ in
         Command example: <code>php artisan monica:update-url https://old.example.com https://new.example.com</code>
       '';
       default = "http${lib.optionalString tlsEnabled "s"}://${cfg.hostname}";
-      defaultText = ''http''${lib.optionalString tlsEnabled "s"}://''${cfg.hostname}'';
+      defaultText = ''http''${lib.optionalString tlsEnabled "s"}://''${config.services.monica.hostname}'';
       example = "https://example.com";
       type = types.str;
     };
diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index c60380445b89..7d9b0e30b640 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -37,7 +37,7 @@ in
       configFile = lib.mkOption {
         type = lib.types.path;
         default = "${cfg.package}/lib/node_modules/sillytavern/config.yaml";
-        defaultText = lib.literalExpression "\${cfg.package}/lib/node_modules/sillytavern/config.yaml";
+        defaultText = lib.literalExpression "\${config.services.sillytavern.package}/lib/node_modules/sillytavern/config.yaml";
         description = ''
           Path to the SillyTavern configuration file.
         '';
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 6d4bd2efa75c..2f9f9bc9340b 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -84,7 +84,7 @@ in
       '';
       default = "http${lib.optionalString tlsEnabled "s"}://${cfg.hostName}";
       defaultText = ''
-        http''${lib.optionalString tlsEnabled "s"}://''${cfg.hostName}
+        http''${lib.optionalString tlsEnabled "s"}://''${config.services.snipe-it.hostName}
       '';
       example = "https://example.com";
       type = types.str;
diff --git a/nixos/modules/services/web-apps/tranquil-pds.nix b/nixos/modules/services/web-apps/tranquil-pds.nix
index b3a5b2fb6fdc..5a26169b0672 100644
--- a/nixos/modules/services/web-apps/tranquil-pds.nix
+++ b/nixos/modules/services/web-apps/tranquil-pds.nix
@@ -105,7 +105,7 @@ in
             path = mkOption {
               type = types.path;
               default = "${cfg.dataDir}/blobs";
-              defaultText = "\${cfg.dataDir}/blobs";
+              defaultText = "\${config.services.tranquil-pds.dataDir}/blobs";
               description = "Directory for storing blobs";
             };
           };
@@ -113,7 +113,7 @@ in
             data_dir = mkOption {
               type = types.path;
               default = "${cfg.dataDir}/store";
-              defaultText = "\${cfg.dataDir}/store";
+              defaultText = "\${config.services.tranquil-pds.dataDir}/store";
               description = "Directory for tranquil-store files";
             };
           };
diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index d707a6c4635c..aa07d8163ebc 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -189,8 +189,10 @@ in
         else
           null;
       defaultText = literalExpression ''
-        if ((cfg.configFile != configFile) || (baseNameOf cfg.configFile) == "Caddyfile") then "caddyfile" else null
-      '';
+        if ((config.services.caddy.configFile != configFile) || (baseNameOf config.services.caddy.configFile) == "Caddyfile") then
+          "caddyfile"
+        else
+          null'';
       example = literalExpression "nginx";
       type = with types; nullOr str;
       description = ''
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index e658d24569e5..10fc0b88cd62 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -259,7 +259,7 @@ in
 
     enrollConfig = lib.mkEnableOption null // {
       default = cfg.panicOnChecksumMismatch;
-      defaultText = lib.literalExpression "boot.loader.limine.panicOnChecksumMismatch";
+      defaultText = lib.literalExpression "config.boot.loader.limine.panicOnChecksumMismatch";
       description = ''
         Whether or not to enroll the config.
         Only works on EFI!
@@ -324,7 +324,7 @@ in
       signAdditionalFiles = {
         enable = lib.mkEnableOption null // {
           default = cfg.secureBoot.enable;
-          defaultText = lib.literalExpression "boot.loader.limine.secureBoot.enable";
+          defaultText = lib.literalExpression "config.boot.loader.limine.secureBoot.enable";
           description = ''
             Whether to sign the files listed in
             {option}`boot.loader.limine.additionalFiles` with
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..a246fab9a392 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -475,8 +475,8 @@ in
         else
           null;
       defaultText = literalExpression ''
-        if cfg.useEFIBoot then "/dev/disk/by-label/${espFilesystemLabel}"
-        else if cfg.useBIOSBoot then "/dev/disk/by-label/BOOT"
+        if config.virtualisation.useEFIBoot then "/dev/disk/by-label/${espFilesystemLabel}"
+        else if config.virtualisation.useBIOSBoot then "/dev/disk/by-label/BOOT"
         else null'';
       example = "/dev/disk/by-label/esp";
       description = ''
@@ -716,7 +716,7 @@ in
     virtualisation.writableStore = mkOption {
       type = types.bool;
       default = cfg.mountHostNixStore;
-      defaultText = literalExpression "cfg.mountHostNixStore";
+      defaultText = literalExpression "config.virtualisation.mountHostNixStore";
       description = ''
         If enabled, the Nix store in the VM is made writable by
         layering an overlay filesystem on top of the host's Nix
@@ -898,7 +898,7 @@ in
     virtualisation.mountHostNixStore = mkOption {
       type = types.bool;
       default = !cfg.useNixStoreImage && !cfg.useBootLoader;
-      defaultText = literalExpression "!cfg.useNixStoreImage && !cfg.useBootLoader";
+      defaultText = literalExpression "!config.virtualisation.useNixStoreImage && !config.virtualisation.useBootLoader";
       description = ''
         Mount the host Nix store via a virtual filesystem.
       '';
@@ -908,7 +908,7 @@ in
       enable = mkOption {
         type = types.bool;
         default = !cfg.useBootLoader;
-        defaultText = "!cfg.useBootLoader";
+        defaultText = literalExpression "!config.virtualisation.useBootLoader";
         description = ''
           If enabled, the virtual machine will boot directly into the kernel instead of through a bootloader.
           Read more about this feature in the [QEMU documentation on Direct Linux Boot](https://qemu-project.gitlab.io/qemu/system/linuxboot.html)
@@ -956,7 +956,7 @@ in
     virtualisation.installBootLoader = mkOption {
       type = types.bool;
       default = cfg.useBootLoader && cfg.useDefaultFilesystems;
-      defaultText = "cfg.useBootLoader && cfg.useDefaultFilesystems";
+      defaultText = literalExpression "config.virtualisation.useBootLoader && config.virtualisation.useDefaultFilesystems";
       description = ''
         Install boot loader to target image.
 
@@ -989,7 +989,7 @@ in
       firmware = mkOption {
         type = types.path;
         default = cfg.efi.OVMF.firmware;
-        defaultText = literalExpression "cfg.efi.OVMF.firmware";
+        defaultText = literalExpression "config.virtualisation.efi.OVMF.firmware";
         description = ''
           Firmware binary for EFI implementation, defaults to OVMF.
         '';
@@ -998,7 +998,7 @@ in
       variables = mkOption {
         type = types.path;
         default = cfg.efi.OVMF.variables;
-        defaultText = literalExpression "cfg.efi.OVMF.variables";
+        defaultText = literalExpression "config.virtualisation.efi.OVMF.variables";
         description = ''
           Platform-specific flash binary for EFI variables, implementation-dependent to the EFI firmware.
           Defaults to OVMF.
@@ -1008,7 +1008,7 @@ in
       keepVariables = mkOption {
         type = types.bool;
         default = cfg.useBootLoader;
-        defaultText = literalExpression "cfg.useBootLoader";
+        defaultText = literalExpression "config.virtualisation.useBootLoader";
         description = "Whether to keep EFI variable values from the generated system image";
       };
     };
diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
index 7fe1df4a2970..0b24e3558d70 100644
--- a/pkgs/applications/editors/neovim/plugin-submodule.nix
+++ b/pkgs/applications/editors/neovim/plugin-submodule.nix
@@ -42,7 +42,7 @@ let
 
         plugin = mkOption {
           type = types.package;
-          example = lib.literalExpression "vimPlugins.vim-fugitive";
+          example = lib.literalExpression "pkgs.vimPlugins.vim-fugitive";
           description = "vim plugin";
         };
       };
diff --git a/pkgs/by-name/tr/treefmt/modules/options.nix b/pkgs/by-name/tr/treefmt/modules/options.nix
index eff5c97a5351..69d692beaada 100644
--- a/pkgs/by-name/tr/treefmt/modules/options.nix
+++ b/pkgs/by-name/tr/treefmt/modules/options.nix
@@ -4,7 +4,7 @@
     name = lib.mkOption {
       type = lib.types.str;
       default = lib.getName config.package + "-with-config";
-      defaultText = lib.literalExpression "\"\${getName package}-with-config\"";
+      defaultText = lib.literalExpression "\"\${lib.getName package}-with-config\"";
       description = ''
         Name to use for the wrapped treefmt package.
       '';
