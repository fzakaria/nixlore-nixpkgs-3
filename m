From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix string misuse and related formatting
Date: Thu, 25 Jul 2019 11:18:19 +0000
Message-ID: <65367.patch.77abb249861f@nixpkgs.nixlore.dev>
In-Reply-To: <65367@nixpkgs.nixlore.dev>
References: <65367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65367/commits/77abb249861f895becccb7e3578d1fb8cf08ecde
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/memcached.nix  |   4 +-
 nixos/modules/services/databases/mongodb.nix  |   8 +-
 nixos/modules/services/databases/mysql.nix    |   8 +-
 nixos/modules/services/databases/openldap.nix |   8 +-
 .../services/desktops/deepin/deepin.nix       |  12 +-
 .../services/development/jupyter/default.nix  |  14 ++-
 nixos/modules/services/mail/postfix.nix       |  72 +++++------
 nixos/modules/services/misc/exhibitor.nix     |   4 +-
 nixos/modules/services/misc/nix-daemon.nix    |   4 +-
 nixos/modules/services/misc/synergy.nix       |   7 +-
 nixos/modules/services/monitoring/nagios.nix  |  28 ++---
 .../network-filesystems/yandex-disk.nix       |   4 +-
 nixos/modules/services/networking/bind.nix    |  40 +++---
 .../networking/ircd-hybrid/default.nix        |  36 +++---
 .../modules/services/networking/mailpile.nix  |   4 +-
 .../modules/services/networking/openfire.nix  |   8 +-
 nixos/modules/services/networking/searx.nix   |   4 +-
 nixos/modules/services/networking/seeks.nix   |   8 +-
 nixos/modules/services/security/haka.nix      |   4 +-
 nixos/modules/services/web-apps/cryptpad.nix  |   4 +-
 .../services/web-apps/pgpkeyserver-lite.nix   |  16 +--
 .../services/web-servers/nginx/default.nix    |  48 ++++----
 nixos/modules/services/web-servers/tomcat.nix |   4 +-
 .../services/web-servers/varnish/default.nix  |  20 +--
 .../services/x11/window-managers/openbox.nix  |   4 +-
 nixos/tests/installer.nix                     |   4 +-
 pkgs/applications/editors/geany/with-vte.nix  |  19 +--
 .../graphics/gimp/plugins/default.nix         |   4 +-
 pkgs/applications/misc/mlterm/default.nix     |   8 +-
 pkgs/applications/misc/mrxvt/default.nix      |   8 +-
 .../misc/quicksynergy/default.nix             |   9 +-
 .../instant-messengers/linphone/default.nix   |  12 +-
 .../networking/mailreaders/aerc/default.nix   |   4 +-
 .../networking/p2p/transgui/default.nix       |   4 +-
 pkgs/applications/video/kino/default.nix      |  16 +--
 .../virtualization/rkt/default.nix            |   8 +-
 .../rust/build-rust-crate/test/default.nix    |   4 +-
 pkgs/data/documentation/stdman/default.nix    |  13 +-
 .../schemas/xml-dtd/docbook/4.1.2.nix         |   6 +-
 .../gnome-2/desktop/scrollkeeper/default.nix  |   4 +-
 pkgs/development/compilers/edk2/default.nix   |   4 +-
 .../libraries/ffmpegthumbnailer/default.nix   |  16 +--
 .../development/libraries/leveldb/default.nix |   4 +-
 .../development/libraries/libnabo/default.nix |   4 +-
 .../libraries/libpointmatcher/default.nix     |   4 +-
 .../libraries/wxwidgets/2.8/default.nix       |   8 +-
 .../libraries/wxwidgets/2.9/default.nix       |   8 +-
 .../libraries/wxwidgets/3.0/default.nix       |   8 +-
 .../libraries/wxwidgets/3.1/default.nix       |   8 +-
 .../python-modules/monty/default.nix          |  18 ++-
 .../gocd-agent/default.nix                    |   4 +-
 .../gocd-server/default.nix                   |   4 +-
 pkgs/games/opentyrian/default.nix             |   9 +-
 pkgs/misc/emulators/bsod/default.nix          |   6 +-
 pkgs/misc/source-and-tags/default.nix         |  21 ++--
 pkgs/os-specific/linux/i810switch/default.nix |   8 +-
 .../linux/libvolume_id/default.nix            |   8 +-
 .../os-specific/linux/ndiswrapper/default.nix |   8 +-
 pkgs/os-specific/linux/pam_ldap/default.nix   |   6 +-
 .../os-specific/linux/pcmciautils/default.nix |   4 +-
 .../os-specific/windows/wxMSW-2.8/default.nix |   8 +-
 pkgs/servers/dict/dictd-db-collector.nix      | 115 +++++++++---------
 pkgs/servers/http/lwan/default.nix            |  20 +--
 pkgs/tools/archivers/ctrtool/default.nix      |   4 +-
 pkgs/tools/graphics/glxinfo/default.nix       |   8 +-
 pkgs/tools/misc/bdf2psf/default.nix           |   4 +-
 pkgs/tools/networking/netkit/tftp/default.nix |   4 +-
 pkgs/tools/text/poedit/default.nix            |   4 +-
 .../tools/typesetting/tex/lkproof/default.nix |   4 +-
 pkgs/tools/typesetting/tex/pgf/1.x.nix        |   4 +-
 pkgs/tools/typesetting/tex/pgf/2.x.nix        |   4 +-
 pkgs/tools/typesetting/tex/pgf/3.x.nix        |   4 +-
 .../typesetting/tex/pgfplots/default.nix      |   4 +-
 73 files changed, 425 insertions(+), 418 deletions(-)

diff --git a/nixos/modules/services/databases/memcached.nix b/nixos/modules/services/databases/memcached.nix
index 052ff1f308eb..6323c3e47018 100644
--- a/nixos/modules/services/databases/memcached.nix
+++ b/nixos/modules/services/databases/memcached.nix
@@ -20,9 +20,7 @@ in
 
       enable = mkOption {
         default = false;
-        description = "
-          Whether to enable Memcached.
-        ";
+        description = "Whether to enable Memcached.";
       };
 
       user = mkOption {
diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index c458a1d648a0..76666ced638e 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -31,18 +31,14 @@ in
 
       enable = mkOption {
         default = false;
-        description = "
-          Whether to enable the MongoDB server.
-        ";
+        description = "Whether to enable the MongoDB server.";
       };
 
       package = mkOption {
         default = pkgs.mongodb;
         defaultText = "pkgs.mongodb";
         type = types.package;
-        description = "
-          Which MongoDB derivation to use.
-        ";
+        description = "Which MongoDB derivation to use.";
       };
 
       user = mkOption {
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index df74cfc9a26b..eb374339570b 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -38,17 +38,13 @@ in
       enable = mkOption {
         type = types.bool;
         default = false;
-        description = "
-          Whether to enable the MySQL server.
-        ";
+        description = "Whether to enable the MySQL server.";
       };
 
       package = mkOption {
         type = types.package;
         example = literalExample "pkgs.mysql";
-        description = "
-          Which MySQL derivation to use. MariaDB packages are supported too.
-        ";
+        description = "Which MySQL derivation to use. MariaDB packages are supported too.";
       };
 
       bind = mkOption {
diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index d8e2c715afb9..63c58e57e7cc 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -41,9 +41,7 @@ in
       enable = mkOption {
         type = types.bool;
         default = false;
-        description = "
-          Whether to enable the ldap server.
-        ";
+        description = "Whether to enable the ldap server.";
       };
 
       user = mkOption {
@@ -147,9 +145,7 @@ in
       extraConfig = mkOption {
         type = types.lines;
         default = "";
-        description = "
-          slapd.conf configuration
-        ";
+        description = "slapd.conf configuration";
         example = literalExample ''
             '''
             include ${pkgs.openldap.out}/etc/schema/core.schema
diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 931bac58aceb..35e4fe90e141 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -8,19 +8,19 @@
 
   options = {
 
-    services.deepin.core.enable = lib.mkEnableOption "
+    services.deepin.core.enable = lib.mkEnableOption ''
       Basic dbus and systemd services, groups and users needed by the
       Deepin Desktop Environment.
-    ";
+    '';
 
-    services.deepin.deepin-menu.enable = lib.mkEnableOption "
+    services.deepin.deepin-menu.enable = lib.mkEnableOption ''
       DBus service for unified menus in Deepin Desktop Environment.
-    ";
+    '';
 
-    services.deepin.deepin-turbo.enable = lib.mkEnableOption "
+    services.deepin.deepin-turbo.enable = lib.mkEnableOption ''
       Turbo service for the Deepin Desktop Environment. It is a daemon
       that helps to launch applications faster.
-    ";
+    '';
 
   };
 
diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index f20860af6e12..910cb311a42c 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -130,13 +130,15 @@ in {
           };
         }
       '';
-      description = "Declarative kernel config
 
-      Kernels can be declared in any language that supports and has the required
-      dependencies to communicate with a jupyter server.
-      In python's case, it means that ipykernel package must always be included in
-      the list of packages of the targeted environment.
-      ";
+      description = ''
+        Declarative kernel config
+
+        Kernels can be declared in any language that supports and has the
+        required dependencies to communicate with a jupyter server. In python's
+        case, it means that ipykernel package must always be included in the
+        list of packages of the targeted environment.
+      '';
     };
   };
 
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index dab1b29aa4be..9fe9742d4f44 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -318,125 +318,125 @@ in
       setgidGroup = mkOption {
         type = types.str;
         default = "postdrop";
-        description = "
+        description = ''
           How to call postfix setgid group (for postdrop). Should
           be uniquely used group.
-        ";
+        '';
       };
 
       networks = mkOption {
         type = types.nullOr (types.listOf types.str);
         default = null;
         example = ["192.168.0.1/24"];
-        description = "
+        description = ''
           Net masks for trusted - allowed to relay mail to third parties -
           hosts. Leave empty to use mynetworks_style configuration or use
           default (localhost-only).
-        ";
+        '';
       };
 
       networksStyle = mkOption {
         type = types.str;
         default = "";
-        description = "
+        description = ''
           Name of standard way of trusted network specification to use,
           leave blank if you specify it explicitly or if you want to use
           default (localhost-only).
-        ";
+        '';
       };
 
       hostname = mkOption {
         type = types.str;
         default = "";
-        description ="
+        description = ''
           Hostname to use. Leave blank to use just the hostname of machine.
           It should be FQDN.
-        ";
+        '';
       };
 
       domain = mkOption {
         type = types.str;
         default = "";
-        description ="
+        description = ''
           Domain to use. Leave blank to use hostname minus first component.
-        ";
+        '';
       };
 
       origin = mkOption {
         type = types.str;
         default = "";
-        description ="
+        description = ''
           Origin to use in outgoing e-mail. Leave blank to use hostname.
-        ";
+        '';
       };
 
       destination = mkOption {
         type = types.nullOr (types.listOf types.str);
         default = null;
         example = ["localhost"];
-        description = "
+        description = ''
           Full (!) list of domains we deliver locally. Leave blank for
           acceptable Postfix default.
-        ";
+        '';
       };
 
       relayDomains = mkOption {
         type = types.nullOr (types.listOf types.str);
         default = null;
         example = ["localdomain"];
-        description = "
+        description = ''
           List of domains we agree to relay to. Default is empty.
-        ";
+        '';
       };
 
       relayHost = mkOption {
         type = types.str;
         default = "";
-        description = "
+        description = ''
           Mail relay for outbound mail.
-        ";
+        '';
       };
 
       relayPort = mkOption {
         type = types.int;
         default = 25;
-        description = "
+        description = ''
           SMTP port for relay mail relay.
-        ";
+        '';
       };
 
       lookupMX = mkOption {
         type = types.bool;
         default = false;
-        description = "
+        description = ''
           Whether relay specified is just domain whose MX must be used.
-        ";
+        '';
       };
 
       postmasterAlias = mkOption {
         type = types.str;
         default = "root";
-        description = "
+        description = ''
           Who should receive postmaster e-mail. Multiple values can be added by
           separating values with comma.
-        ";
+        '';
       };
 
       rootAlias = mkOption {
         type = types.str;
         default = "";
-        description = "
+        description = ''
           Who should receive root e-mail. Blank for no redirection.
           Multiple values can be added by separating values with comma.
-        ";
+        '';
       };
 
       extraAliases = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Additional entries to put verbatim into aliases file, cf. man-page aliases(8).
-        ";
+        '';
       };
 
       aliasMapType = mkOption {
@@ -460,9 +460,9 @@ in
       extraConfig = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Extra lines to be added verbatim to the main.cf configuration file.
-        ";
+        '';
       };
 
       sslCert = mkOption {
@@ -487,17 +487,17 @@ in
         type = types.str;
         default = "";
         example = "+";
-        description = "
+        description = ''
           Delimiter for address extension: so mail to user+test can be handled by ~user/.forward+test
-        ";
+        '';
       };
 
       virtual = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Entries for the virtual alias map, cf. man-page virtual(8).
-        ";
+        '';
       };
 
       virtualMapType = mkOption {
@@ -523,9 +523,9 @@ in
 
       transport = mkOption {
         default = "";
-        description = "
+        description = ''
           Entries for the transport map, cf. man-page transport(8).
-        ";
+        '';
       };
 
       dnsBlacklists = mkOption {
diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
index 665084a8ae05..8c45dccef985 100644
--- a/nixos/modules/services/misc/exhibitor.nix
+++ b/nixos/modules/services/misc/exhibitor.nix
@@ -70,9 +70,7 @@ in
       enable = mkOption {
         type = types.bool;
         default = false;
-        description = "
-          Whether to enable the exhibitor server.
-        ";
+        description = "Whether to enable the exhibitor server.";
       };
       # See https://github.com/soabase/exhibitor/wiki/Running-Exhibitor for what these mean
       # General options for any type of config
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index d8f90f1539c1..d975199c5d4b 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -133,7 +133,7 @@ in
       useSandbox = mkOption {
         type = types.either types.bool (types.enum ["relaxed"]);
         default = true;
-        description = "
+        description = ''
           If set, Nix will perform builds in a sandboxed environment that it
           will set up automatically for each build. This prevents impurities
           in builds by disallowing access to dependencies outside of the Nix
@@ -142,7 +142,7 @@ in
           impact due to the initial setup time of a sandbox for each build. It
           doesn't affect derivation hashes, so changing this option will not
           trigger a rebuild of packages.
-        ";
+        '';
       };
 
       sandboxPaths = mkOption {
diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index b89cb41ac3ad..645a64ad4a02 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -21,9 +21,10 @@ in
       client = {
         enable = mkOption {
           default = false;
-          description = "
-            Whether to enable the Synergy client (receive keyboard and mouse events from a Synergy server).
-          ";
+          description = ''
+            Whether to enable the Synergy client (receive keyboard and mouse
+            events from a Synergy server).
+          '';
         };
         screenName = mkOption {
           default = "";
diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
index 6a3b97769462..81c61070833f 100644
--- a/nixos/modules/services/monitoring/nagios.nix
+++ b/nixos/modules/services/monitoring/nagios.nix
@@ -76,65 +76,65 @@ in
     services.nagios = {
       enable = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to use <link
           xlink:href='http://www.nagios.org/'>Nagios</link> to monitor
           your system or network.
-        ";
+        '';
       };
 
       objectDefs = mkOption {
-        description = "
+        description = ''
           A list of Nagios object configuration files that must define
           the hosts, host groups, services and contacts for the
           network that you want Nagios to monitor.
-        ";
+        '';
       };
 
       plugins = mkOption {
         type = types.listOf types.package;
         default = [pkgs.nagiosPluginsOfficial pkgs.ssmtp];
         defaultText = "[pkgs.nagiosPluginsOfficial pkgs.ssmtp]";
-        description = "
+        description = ''
           Packages to be added to the Nagios <envar>PATH</envar>.
           Typically used to add plugins, but can be anything.
-        ";
+        '';
       };
 
       mainConfigFile = mkOption {
         type = types.package;
         default = nagiosCfgFile;
         defaultText = "nagiosCfgFile";
-        description = "
+        description = ''
           Derivation for the main configuration file of Nagios.
-        ";
+        '';
       };
 
       cgiConfigFile = mkOption {
         type = types.package;
         default = nagiosCGICfgFile;
         defaultText = "nagiosCGICfgFile";
-        description = "
+        description = ''
           Derivation for the configuration file of Nagios CGI scripts
           that can be used in web servers for running the Nagios web interface.
-        ";
+        '';
       };
 
       enableWebInterface = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to enable the Nagios web interface.  You should also
           enable Apache (<option>services.httpd.enable</option>).
-        ";
+        '';
       };
 
       urlPath = mkOption {
         default = "/nagios";
-        description = "
+        description = ''
           The URL path under which the Nagios web interface appears.
           That is, you can access the Nagios web interface through
           <literal>http://<replaceable>server</replaceable>/<replaceable>urlPath</replaceable></literal>.
-        ";
+        '';
       };
     };
   };
diff --git a/nixos/modules/services/network-filesystems/yandex-disk.nix b/nixos/modules/services/network-filesystems/yandex-disk.nix
index e93f45b49867..b9a2f40b06c8 100644
--- a/nixos/modules/services/network-filesystems/yandex-disk.nix
+++ b/nixos/modules/services/network-filesystems/yandex-disk.nix
@@ -22,9 +22,9 @@ in
 
       enable = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to enable Yandex-disk client. See https://disk.yandex.ru/
-        ";
+        '';
       };
 
       username = mkOption {
diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 06af4dbcca4e..addf7740109f 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -70,62 +70,62 @@ in
 
       enable = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to enable BIND domain name server.
-        ";
+        '';
       };
 
       cacheNetworks = mkOption {
         default = ["127.0.0.0/24"];
-        description = "
+        description = ''
           What networks are allowed to use us as a resolver.
-        ";
+        '';
       };
 
       blockedNetworks = mkOption {
         default = [];
-        description = "
+        description = ''
           What networks are just blocked.
-        ";
+        '';
       };
 
       ipv4Only = mkOption {
         default = false;
-        description = "
+        description = ''
           Only use ipv4, even if the host supports ipv6.
-        ";
+        '';
       };
 
       forwarders = mkOption {
         default = config.networking.nameservers;
-        description = "
+        description = ''
           List of servers we should forward requests to.
-        ";
+        '';
       };
 
       listenOn = mkOption {
         default = ["any"];
         type = types.listOf types.str;
-        description = "
+        description = ''
           Interfaces to listen on.
-        ";
+        '';
       };
 
       listenOnIpv6 = mkOption {
         default = ["any"];
         type = types.listOf types.str;
-        description = "
+        description = ''
           Ipv6 interfaces to listen on.
-        ";
+        '';
       };
 
       zones = mkOption {
         default = [];
-        description = "
+        description = ''
           List of zones we claim authority over.
             master=false means slave server; slaves means addresses
            who may request zone transfer.
-        ";
+        '';
         example = [{
           name = "example.com";
           master = false;
@@ -139,9 +139,9 @@ in
       extraConfig = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Extra lines to be added verbatim to the generated named configuration file.
-        ";
+        '';
       };
 
       extraOptions = mkOption {
@@ -157,10 +157,10 @@ in
         type = types.path;
         default = confFile;
         defaultText = "confFile";
-        description = "
+        description = ''
           Overridable config file to use for named. By default, that
           generated by nixos.
-        ";
+        '';
       };
 
     };
diff --git a/nixos/modules/services/networking/ircd-hybrid/default.nix b/nixos/modules/services/networking/ircd-hybrid/default.nix
index 2bd898edf897..0f67d8679a04 100644
--- a/nixos/modules/services/networking/ircd-hybrid/default.nix
+++ b/nixos/modules/services/networking/ircd-hybrid/default.nix
@@ -38,69 +38,69 @@ in
 
       enable = mkOption {
         default = false;
-        description = "
+        description = ''
           Enable IRCD.
-        ";
+        '';
       };
 
       serverName = mkOption {
         default = "hades.arpa";
-        description = "
+        description = ''
           IRCD server name.
-        ";
+        '';
       };
 
       sid = mkOption {
         default = "0NL";
-        description = "
+        description = ''
           IRCD server unique ID in a net of servers.
-        ";
+        '';
       };
 
       description = mkOption {
         default = "Hybrid-7 IRC server.";
-        description = "
+        description = ''
           IRCD server description.
-        ";
+        '';
       };
 
       rsaKey = mkOption {
         default = null;
         example = literalExample "/root/certificates/irc.key";
-        description = "
+        description = ''
           IRCD server RSA key.
-        ";
+        '';
       };
 
       certificate = mkOption {
         default = null;
         example = literalExample "/root/certificates/irc.pem";
-        description = "
+        description = ''
           IRCD server SSL certificate. There are some limitations - read manual.
-        ";
+        '';
       };
 
       adminEmail = mkOption {
         default = "<bit-bucket@example.com>";
         example = "<name@domain.tld>";
-        description = "
+        description = ''
           IRCD server administrator e-mail.
-        ";
+        '';
       };
 
       extraIPs = mkOption {
         default = [];
         example = ["127.0.0.1"];
-        description = "
+        description = ''
           Extra IP's to bind.
-        ";
+        '';
       };
 
       extraPort = mkOption {
         default = "7117";
-        description = "
+        description = ''
           Extra port to avoid filtering.
-        ";
+        '';
       };
 
     };
diff --git a/nixos/modules/services/networking/mailpile.nix b/nixos/modules/services/networking/mailpile.nix
index c42d3d5a44cb..2cd34bfb5d12 100644
--- a/nixos/modules/services/networking/mailpile.nix
+++ b/nixos/modules/services/networking/mailpile.nix
@@ -20,9 +20,7 @@ in
     services.mailpile = {
       enable = mkOption {
         default = false;
-        description = "
-          Whether to enable Mailpile the mail client.
-        ";
+        description = "Whether to enable Mailpile the mail client.";
       };
       hostname = mkOption {
         default = "localhost";
diff --git a/nixos/modules/services/networking/openfire.nix b/nixos/modules/services/networking/openfire.nix
index 4059eb3db83d..71075e794bb6 100644
--- a/nixos/modules/services/networking/openfire.nix
+++ b/nixos/modules/services/networking/openfire.nix
@@ -11,16 +11,16 @@ with lib;
 
       enable = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to enable OpenFire XMPP server.
-        ";
+        '';
       };
 
       usePostgreSQL = mkOption {
         default = true;
-        description = "
+        description = ''
           Whether you use PostgreSQL service for your storage back-end.
-        ";
+        '';
       };
 
     };
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 9412d0ef8a62..46920037d3da 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -24,11 +24,11 @@ in
       configFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        description = "
+        description = ''
           The path of the Searx server configuration file. If no file
           is specified, a default file is used (default config file has
           debug mode enabled).
-        ";
+        '';
       };
 
       package = mkOption {
diff --git a/nixos/modules/services/networking/seeks.nix b/nixos/modules/services/networking/seeks.nix
index 40729225b6d0..276860ceb6ab 100644
--- a/nixos/modules/services/networking/seeks.nix
+++ b/nixos/modules/services/networking/seeks.nix
@@ -23,18 +23,18 @@ in
       enable = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Whether to enable the Seeks server.
-        ";
+        '';
       };
 
       confDir = mkOption {
         default = "";
         type = types.str;
-        description = "
+        description = ''
           The Seeks server configuration. If it is not specified,
           a default configuration is used.
-        ";
+        '';
       };
 
     };
diff --git a/nixos/modules/services/security/haka.nix b/nixos/modules/services/security/haka.nix
index b64a1b4d03e0..9331a3882947 100644
--- a/nixos/modules/services/security/haka.nix
+++ b/nixos/modules/services/security/haka.nix
@@ -61,9 +61,9 @@ in
         default = pkgs.haka;
         defaultText = "pkgs.haka";
         type = types.package;
-        description = "
+        description = ''
           Which Haka derivation to use.
-        ";
+        '';
       };
 
       configFile = mkOption {
diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
index 69a89107d310..cafa7c4fe10a 100644
--- a/nixos/modules/services/web-apps/cryptpad.nix
+++ b/nixos/modules/services/web-apps/cryptpad.nix
@@ -13,9 +13,9 @@ in
       default = pkgs.cryptpad;
       defaultText = "pkgs.cryptpad";
       type = types.package;
-      description = "
+      description = ''
         Cryptpad package to use.
-      ";
+      '';
     };
 
     configFile = mkOption {
diff --git a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
index 93f69bd12651..339a84d9db8c 100644
--- a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
+++ b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
@@ -23,32 +23,32 @@ in
         default = pkgs.pgpkeyserver-lite;
         defaultText = "pkgs.pgpkeyserver-lite";
         type = types.package;
-        description = "
+        description = ''
           Which webgui derivation to use.
-        ";
+        '';
       };
 
       hostname = mkOption {
         type = types.str;
-        description = "
+        description = ''
           Which hostname to set the vHost to that is proxying to sks.
-        ";
+        '';
       };     
 
       hkpAddress = mkOption {
         default = builtins.head sksCfg.hkpAddress;
         type = types.str;
-        description = "
+        description = ''
           Wich ip address the sks-keyserver is listening on.
-        ";
+        '';
       };
 
       hkpPort = mkOption {
         default = sksCfg.hkpPort;
         type = types.int;
-        description = "
+        description = ''
           Which port the sks-keyserver is listening on.
-        ";
+        '';
       };
     };
   };
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 2b7fcb314041..11b9ecb23581 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -284,57 +284,57 @@ in
       statusPage = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Enable status page reachable from localhost on http://127.0.0.1/nginx_status.
-        ";
+        '';
       };
 
       recommendedTlsSettings = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Enable recommended TLS settings.
-        ";
+        '';
       };
 
       recommendedOptimisation = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Enable recommended optimisation settings.
-        ";
+        '';
       };
 
       recommendedGzipSettings = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Enable recommended gzip settings.
-        ";
+        '';
       };
 
       recommendedProxySettings = mkOption {
         default = false;
         type = types.bool;
-        description = "
+        description = ''
           Enable recommended proxy settings.
-        ";
+        '';
       };
 
       package = mkOption {
         default = pkgs.nginxStable;
         defaultText = "pkgs.nginxStable";
         type = types.package;
-        description = "
+        description = ''
           Nginx package to use. This defaults to the stable version. Note
           that the nginx team recommends to use the mainline version which
           available in nixpkgs as <literal>nginxMainline</literal>.
-        ";
+        '';
       };
 
       logError = mkOption {
         default = "stderr";
-        description = "
+        description = ''
           Configures logging.
           The first parameter defines a file that will store the log. The
           special value stderr selects the standard error file. Logging to
@@ -345,7 +345,7 @@ in
           increasing severity. Setting a certain log level will cause all
           messages of the specified and more severe log levels to be logged.
           If this parameter is omitted then error is used.
-        ";
+        '';
       };
 
       preStart =  mkOption {
@@ -356,19 +356,19 @@ in
           test `stat -c %a ${cfg.stateDir}/logs` = "750" || chmod 750 ${cfg.stateDir}/logs
           chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
         '';
-        description = "
+        description = ''
           Shell commands executed before the service's nginx is started.
-        ";
+        '';
       };
 
       config = mkOption {
         default = "";
-        description = "
+        description = ''
           Verbatim nginx.conf configuration.
           This is mutually exclusive with the structured configuration
           via virtualHosts and the recommendedXyzSettings configuration
           options. See appendConfig for appending to the generated http block.
-        ";
+        '';
       };
 
       appendConfig = mkOption {
@@ -405,12 +405,12 @@ in
       httpConfig = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Configuration lines to be set inside the http block.
           This is mutually exclusive with the structured configuration
           via virtualHosts and the recommendedXyzSettings configuration
           options. See appendHttpConfig for appending to the generated http block.
-        ";
+        '';
       };
 
       eventsConfig = mkOption {
@@ -424,18 +424,18 @@ in
       appendHttpConfig = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Configuration lines to be appended to the generated http block.
           This is mutually exclusive with using config and httpConfig for
           specifying the whole http block verbatim.
-        ";
+        '';
       };
 
       stateDir = mkOption {
         default = "/var/spool/nginx";
-        description = "
+        description = ''
           Directory holding all state for nginx to run.
-        ";
+        '';
       };
 
       user = mkOption {
diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 68261c50324d..c1e4d40c1bc4 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -111,10 +111,10 @@ in
       serverXml = mkOption {
         type = types.lines;
         default = "";
-        description = "
+        description = ''
           Verbatim server.xml configuration.
           This is mutually exclusive with the virtualHosts options.
-        ";
+        '';
       };
 
       commonLibs = mkOption {
diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
index 63f967185c2d..cc0c434b1558 100644
--- a/nixos/modules/services/web-servers/varnish/default.nix
+++ b/nixos/modules/services/web-servers/varnish/default.nix
@@ -25,42 +25,42 @@ in
       http_address = mkOption {
         type = types.str;
         default = "*:6081";
-        description = "
+        description = ''
           HTTP listen address and port.
-        ";
+        '';
       };
 
       config = mkOption {
         type = types.lines;
-        description = "
+        description = ''
           Verbatim default.vcl configuration.
-        ";
+        '';
       };
 
       stateDir = mkOption {
         type = types.path;
         default = "/var/spool/varnish/${config.networking.hostName}";
-        description = "
+        description = ''
           Directory holding all state for Varnish to run.
-        ";
+        '';
       };
 
       extraModules = mkOption {
         type = types.listOf types.package;
         default = [];
         example = literalExample "[ pkgs.varnish5Packages.geoip ]";
-        description = "
+        description = ''
           Varnish modules (except 'std').
-        ";
+        '';
       };
 
       extraCommandLine = mkOption {
         type = types.str;
         default = "";
         example = "-s malloc,256M";
-        description = "
+        description = ''
           Command line switches for varnishd (run 'varnishd -?' to get list of options)
-        ";
+        '';
       };
     };
 
diff --git a/nixos/modules/services/x11/window-managers/openbox.nix b/nixos/modules/services/x11/window-managers/openbox.nix
index 165772d1aa09..86d6fe0b422d 100644
--- a/nixos/modules/services/x11/window-managers/openbox.nix
+++ b/nixos/modules/services/x11/window-managers/openbox.nix
@@ -14,9 +14,9 @@ in
     services.xserver.windowManager = {
       session = [{
         name = "openbox";
-        start = "
+        start = ''
           ${pkgs.openbox}/bin/openbox-session
-        ";
+        '';
       }];
     };
     environment.systemPackages = [ pkgs.openbox ];
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index a136678c6eff..c5fba80d3ffb 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -394,10 +394,10 @@ let
            boot.loader.grub.configurationName = lib.mkForce "Work";
 
            environment.etc = {
-             "gitconfig".text = "
+             "gitconfig".text = '''
                [core]
                  gitproxy = none for work.com
-                 ";
+                 ''';
            };
          }
          ];
diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
index ac35560c7f63..c840abed9f40 100644
--- a/pkgs/applications/editors/geany/with-vte.nix
+++ b/pkgs/applications/editors/geany/with-vte.nix
@@ -1,8 +1,13 @@
 { runCommand, makeWrapper, geany, gnome2 }:
-let name = builtins.replaceStrings ["geany-"] ["geany-with-vte-"] geany.name;
-in
-runCommand "${name}" { nativeBuildInputs = [ makeWrapper ]; inherit (geany.meta); } "
-   mkdir -p $out
-   ln -s ${geany}/share $out
-   makeWrapper ${geany}/bin/geany $out/bin/geany --prefix LD_LIBRARY_PATH : ${gnome2.vte}/lib
-"
+
+let
+  name = builtins.replaceStrings [ "geany-" ] [ "geany-with-vte-" ] geany.name;
+
+in runCommand "${name}" {
+  nativeBuildInputs = [ makeWrapper ];
+  inherit (geany) meta;
+} ''
+  mkdir -p $out
+  ln -s ${geany}/share $out
+  makeWrapper ${geany}/bin/geany $out/bin/geany --prefix LD_LIBRARY_PATH : ${gnome2.vte}/lib
+''
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 1787b1d9e7fc..74e60e3e4a8c 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -169,9 +169,9 @@ stdenv.lib.makeScope pkgs.newScope (self: with self; {
 
     buildInputs = with pkgs; [ lensfun exiv2 ];
 
-    installPhase = "
+    installPhase = ''
       installPlugins gimp-lensfun
-    ";
+    '';
 
     meta = {
       description = "GIMP plugin to correct lens distortion using the lensfun library and database";
diff --git a/pkgs/applications/misc/mlterm/default.nix b/pkgs/applications/misc/mlterm/default.nix
index 2cfa6010853f..05cc3a657bea 100644
--- a/pkgs/applications/misc/mlterm/default.nix
+++ b/pkgs/applications/misc/mlterm/default.nix
@@ -39,15 +39,15 @@ stdenv.mkDerivation rec {
       --replace "-m 2755 -g utmp" " " \
       --replace "-m 4755 -o root" " "
   '';
-  NIX_LDFLAGS = "
+  NIX_LDFLAGS = ''
     -L${stdenv.cc.cc.lib}/lib
     -lX11 -lgdk_pixbuf-2.0 -lcairo -lfontconfig -lfreetype -lXft
     -lvte-2.91 -lgtk-3 -lharfbuzz -lfribidi -lm17n
-  " + stdenv.lib.optionalString (openssl != null) "
+  '' + stdenv.lib.optionalString (openssl != null) ''
     -lcrypto
-  " + stdenv.lib.optionalString (libssh2 != null) "
+  '' + stdenv.lib.optionalString (libssh2 != null) ''
     -lssh2
-  ";
+  '';
 
   configureFlags = [
     "--with-x=yes"
diff --git a/pkgs/applications/misc/mrxvt/default.nix b/pkgs/applications/misc/mrxvt/default.nix
index a6efb19b5774..1ff44138dfd9 100644
--- a/pkgs/applications/misc/mrxvt/default.nix
+++ b/pkgs/applications/misc/mrxvt/default.nix
@@ -29,10 +29,10 @@ stdenv.mkDerivation {
 
   meta = { 
     description = "Lightweight multitabbed feature-rich X11 terminal emulator";
-    longDescription = "
-    	Multitabbed lightweight terminal emulator based on rxvt. 
-	Supports transparency, backgroundimages, freetype fonts, ...
-    ";
+    longDescription = ''
+      Multitabbed lightweight terminal emulator based on rxvt. 
+      Supports transparency, backgroundimages, freetype fonts, ...
+    '';
     homepage = https://sourceforge.net/projects/materm;
     license = "GPL";
     platforms = stdenv.lib.platforms.linux;
diff --git a/pkgs/applications/misc/quicksynergy/default.nix b/pkgs/applications/misc/quicksynergy/default.nix
index b2616bf7b778..a8c10d4b95fd 100644
--- a/pkgs/applications/misc/quicksynergy/default.nix
+++ b/pkgs/applications/misc/quicksynergy/default.nix
@@ -13,12 +13,12 @@ stdenv.mkDerivation rec {
     gtk2
     synergy
   ];
-  preBuild = "
+  preBuild = ''
     sed -i 's@/usr/bin@${synergy.out}/bin@' src/synergy_config.c
-  ";
+  '';
   meta = {
     description = "GUI application to share mouse and keyboard between computers";
-    longDescription = "
+    longDescription = ''
       QuickSynergy is a graphical interface (GUI) for easily configuring
       Synergy2, an application that allows the user to share his mouse and
       keyboard between two or more computers.
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
       operating systems, such as Mac OS, Linux and Windows.
 
       Remember to open port 24800 (used by synergys program) if you want to
-      host mouse and keyboard.";
+      host mouse and keyboard.
+    '';
     homepage = https://sourceforge.net/projects/quicksynergy/;
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.spinus ];
diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 4282e99a712e..27c809e01017 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -36,12 +36,12 @@ stdenv.mkDerivation rec {
     (python.withPackages (ps: [ ps.pystache ps.six ]))
   ];
 
-  NIX_CFLAGS_COMPILE = " -Wno-error -I${glib.dev}/include/glib-2.0
-    -I${glib.out}/lib/glib-2.0/include -I${gtk2.dev}/include/gtk-2.0/
-    -I${cairo.dev}/include/cairo -I${pango.dev}/include/pango-1.0
-    -I${gtk2}/lib/gtk-2.0/include
-    -DLIBLINPHONE_GIT_VERSION=\"v${version}\"
-    ";
+  NIX_CFLAGS_COMPILE = ''
+    -Wno-error -I${glib.dev}/include/glib-2.0 -I${glib.out}/lib/glib-2.0/include
+    -I${gtk2.dev}/include/gtk-2.0/ -I${cairo.dev}/include/cairo
+    -I${pango.dev}/include/pango-1.0 -I${gtk2}/lib/gtk-2.0/include
+    -DLIBLINPHONE_GIT_VERSION="v${version}"
+  '';
 
   postInstall = ''
     for i in $(cd $out/bin && ls); do
diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 0f681c47aa73..8649763ae037 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -24,11 +24,11 @@ buildGoModule rec {
 
   buildInputs = [ python3 perl ];
 
-  buildPhase = "
+  buildPhase = ''
     runHook preBuild
     # we use make instead of go build
     runHook postBuild
-  ";
+  '';
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
index d4823988526e..94644db5ffb7 100644
--- a/pkgs/applications/networking/p2p/transgui/default.nix
+++ b/pkgs/applications/networking/p2p/transgui/default.nix
@@ -18,11 +18,11 @@ stdenv.mkDerivation rec {
     libX11 glib gtk2 gdk_pixbuf pango atk cairo openssl
   ];
 
-  NIX_LDFLAGS = "
+  NIX_LDFLAGS = ''
     -L${stdenv.cc.cc.lib}/lib
     -lX11 -lglib-2.0 -lgtk-x11-2.0 -lgdk-x11-2.0
     -lgdk_pixbuf-2.0 -lpango-1.0 -latk-1.0 -lcairo -lc -lcrypto
-  ";
+  '';
 
   prePatch = ''
     substituteInPlace restranslator.pas --replace /usr/ $out/
diff --git a/pkgs/applications/video/kino/default.nix b/pkgs/applications/video/kino/default.nix
index 4ddd84433e88..b9127a3eea8d 100644
--- a/pkgs/applications/video/kino/default.nix
+++ b/pkgs/applications/video/kino/default.nix
@@ -78,16 +78,16 @@ stdenv.mkDerivation {
 
   patches = [ ./kino-1.3.4-v4l1.patch ./kino-1.3.4-libav-0.7.patch ./kino-1.3.4-libav-0.8.patch ]; #./kino-1.3.4-libavcodec-pkg-config.patch ];
 
-  postInstall = "
-    rpath=`patchelf --print-rpath \$out/bin/kino`;
-    for i in $\buildInputs; do
-      echo adding \$i/lib
-      rpath=\$rpath\${rpath:+:}\$i/lib
+  postInstall = ''
+    rpath=`patchelf --print-rpath $out/bin/kino`;
+    for i in $buildInputs; do
+      echo adding $i/lib
+      rpath=$rpath''${rpath:+:}$i/lib
     done
-    for i in \$out/bin/*; do
-      patchelf --set-rpath \"\$rpath\" \"\$i\"
+    for i in $out/bin/*; do
+      patchelf --set-rpath "$rpath" "$i"
     done
-  ";
+  '';
 
   meta = {
       description = "Non-linear DV editor for GNU/Linux";
diff --git a/pkgs/applications/virtualization/rkt/default.nix b/pkgs/applications/virtualization/rkt/default.nix
index 0f53ede188ce..12469e6576c1 100644
--- a/pkgs/applications/virtualization/rkt/default.nix
+++ b/pkgs/applications/virtualization/rkt/default.nix
@@ -38,10 +38,10 @@ in stdenv.mkDerivation rec {
     ./autogen.sh
     configureFlagsArray=(
       --with-stage1-flavors=${builtins.concatStringsSep "," stage1Flavours}
-      ${if lib.findFirst (p: p == "coreos") null stage1Flavours != null then "
-      --with-coreos-local-pxe-image-path=${stage1BaseImage}
-      --with-coreos-local-pxe-image-systemd-version=v${coreosImageSystemdVersion}
-      " else "" }
+      ${if lib.findFirst (p: p == "coreos") null stage1Flavours != null then ''
+        --with-coreos-local-pxe-image-path=${stage1BaseImage}
+        --with-coreos-local-pxe-image-systemd-version=v${coreosImageSystemdVersion}
+      '' else ""}
       --with-stage1-default-location=$out/${stage1Dir}/stage1-${builtins.elemAt stage1Flavours 0}.aci
     );
   '';
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index f3f9ef377c8c..efdba19b8d5a 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -98,7 +98,7 @@ let
   };
   test = runCommand "run-buildRustCrate-tests" {
     nativeBuildInputs = builtins.attrValues tests;
-  } "
+  } ''
     touch $out
-  ";
+  '';
 }
diff --git a/pkgs/data/documentation/stdman/default.nix b/pkgs/data/documentation/stdman/default.nix
index 25df45258a6f..c2cf95fc0096 100644
--- a/pkgs/data/documentation/stdman/default.nix
+++ b/pkgs/data/documentation/stdman/default.nix
@@ -13,19 +13,20 @@ stdenv.mkDerivation rec {
 
   outputDevdoc = "out";
 
-  preConfigure = "
+  preConfigure = ''
     patchShebangs ./configure
     patchShebangs ./do_install
-  ";
+  '';
 
   buildInputs = [ curl ];
 
   meta = with stdenv.lib; {
     description = "Formatted C++17 stdlib man pages (cppreference)";
-    longDescription = "stdman is a tool that parses archived HTML
-      files from cppreference and generates groff-formatted manual
-      pages for Unix-based systems. The goal is to provide excellent
-      formatting for easy readability.";
+    longDescription = ''
+      stdman is a tool that parses archived HTML files from cppreference and
+      generates groff-formatted manual pages for Unix-based systems. The goal is
+      to provide excellent formatting for easy readability.
+    '';
     homepage = https://github.com/jeaye/stdman;
     license = licenses.mit;
     platforms = platforms.unix;
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
index 35e69641f116..533daf49f78e 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
@@ -18,9 +18,11 @@ import ./generic.nix {
     url = http://www.docbook.org/xml/4.1.2/docbkx412.zip;
     sha256 = "0wkp5rvnqj0ghxia0558mnn4c7s3n501j99q2isp3sp0ci069w1h";
   };
-  postInstall = "
+
+  postInstall = ''
     sed 's|V4.2|V4.1.2|g' < ${docbook42catalog} > catalog.xml
-  ";
+  '';
+
   meta = {
     branch = "4.1.2";
   };
diff --git a/pkgs/desktops/gnome-2/desktop/scrollkeeper/default.nix b/pkgs/desktops/gnome-2/desktop/scrollkeeper/default.nix
index 7c713cb91221..fb20c615d70f 100644
--- a/pkgs/desktops/gnome-2/desktop/scrollkeeper/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/scrollkeeper/default.nix
@@ -8,10 +8,10 @@ stdenv.mkDerivation {
   };
 
   # The fuloong2f is not supported by scrollkeeper-0.3.14 config.guess
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace extract/dtds/Makefile.am --replace /usr/bin/xmlcatalog xmlcatalog
     cp ${automake}/share/automake*/config.{sub,guess} .
-  ";
+  '';
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libxml2 libxslt gettext ]
diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 809fc6a4cf1a..88d3b2af970c 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -81,9 +81,9 @@ edk2 = stdenv.mkDerivation {
         . ${edk2}/edksetup.sh BaseTools
       '';
 
-      buildPhase = "
+      buildPhase = ''
         build
-      ";
+      '';
 
       installPhase = "mv -v Build/*/* $out";
     } // (removeAttrs attrs [ "buildInputs" ] );
diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
index a1cc11fb8c1e..8a41945249f4 100644
--- a/pkgs/development/libraries/ffmpegthumbnailer/default.nix
+++ b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
@@ -18,14 +18,14 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib;  {
     homepage = https://github.com/dirkvdb/ffmpegthumbnailer;
     description = "A lightweight video thumbnailer";
-    longDescription = "FFmpegthumbnailer is a lightweight video 
-        thumbnailer that can be used by file managers to create thumbnails
-        for your video files. The thumbnailer uses ffmpeg o decode frames
-        from the video files, so supported videoformats depend on the
-        configuration flags of ffmpeg.
-        This thumbnailer was designed to be as fast and lightweight as possible.
-        The only dependencies are ffmpeg and libpng.
-    ";
+    longDescription = ''
+      FFmpegthumbnailer is a lightweight video thumbnailer that can be used by
+      file managers to create thumbnails for your video files. The thumbnailer
+      uses ffmpeg to decode frames from the video files, so supported
+      videoformats depend on the configuration flags of ffmpeg. This thumbnailer
+      was designed to be as fast and lightweight as possible. The only
+      dependencies are ffmpeg and libpng.
+    '';
     platforms = platforms.linux;
     license = licenses.gpl2;
     maintainers = [ maintainers.jagajaga ];
diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
index b18af4cf8344..4ea2a9893c12 100644
--- a/pkgs/development/libraries/leveldb/default.nix
+++ b/pkgs/development/libraries/leveldb/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
       install_name_tool -id $out/lib/$file $file
     done
   '') + # XXX consider removing above after transition to cmake in the next release
-  "
+  ''
     mkdir -p $out/{bin,lib,include}
 
     cp -r include $out
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     cp out-static/lib* $out/lib
 
     cp out-static/leveldbutil $out/bin
-  ";
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://github.com/google/leveldb;
diff --git a/pkgs/development/libraries/libnabo/default.nix b/pkgs/development/libraries/libnabo/default.nix
index b461bfb3ddfe..8ae7eaa41984 100644
--- a/pkgs/development/libraries/libnabo/default.nix
+++ b/pkgs/development/libraries/libnabo/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  cmakeFlags = "
+  cmakeFlags = ''
     -DEIGEN_INCLUDE_DIR=${eigen}/include/eigen3
-  ";
+  '';
 
   doCheck = true;
   checkTarget = "test";
diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
index cd841a9d8f84..c36933dff9ef 100644
--- a/pkgs/development/libraries/libpointmatcher/default.nix
+++ b/pkgs/development/libraries/libpointmatcher/default.nix
@@ -16,9 +16,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  cmakeFlags = "
+  cmakeFlags = ''
     -DEIGEN_INCLUDE_DIR=${eigen}/include/eigen3
-  ";
+  '';
 
   doCheck = true;
   checkPhase = ''
diff --git a/pkgs/development/libraries/wxwidgets/2.8/default.nix b/pkgs/development/libraries/wxwidgets/2.8/default.nix
index b952e8b12673..44990d7f2f7c 100644
--- a/pkgs/development/libraries/wxwidgets/2.8/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.8/default.nix
@@ -46,18 +46,18 @@ stdenv.mkDerivation rec {
   # Work around a bug in configure.
   NIX_CFLAGS_COMPILE = [ "-DHAVE_X11_XLIB_H=1" "-lX11" "-lcairo" "-Wno-narrowing" ];
 
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
     substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
     substituteInPlace configure --replace /usr /no-such-path
-  ";
+  '';
 
   postBuild = "(cd contrib/src && make)";
 
-  postInstall = "
+  postInstall = ''
     (cd contrib/src && make install)
     (cd $out/include && ln -s wx-*/* .)
-  ";
+  '';
 
   passthru = {
     inherit compat24 compat26 unicode;
diff --git a/pkgs/development/libraries/wxwidgets/2.9/default.nix b/pkgs/development/libraries/wxwidgets/2.9/default.nix
index 369d011f9b3c..7cea996b773a 100644
--- a/pkgs/development/libraries/wxwidgets/2.9/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.9/default.nix
@@ -52,11 +52,11 @@ stdenv.mkDerivation {
 
   SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib ";
 
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
     substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
     substituteInPlace configure --replace /usr /no-such-path
-  " + optionalString stdenv.isDarwin ''
+  '' + optionalString stdenv.isDarwin ''
     substituteInPlace configure --replace \
       'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
       'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
@@ -65,9 +65,9 @@ stdenv.mkDerivation {
       -lSystem
   '';
 
-  postInstall = "
+  postInstall = ''
     (cd $out/include && ln -s wx-*/* .)
-  ";
+  '';
 
   passthru = {
     inherit compat24 compat26 unicode;
diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
index b33b0b15331a..5fc282517cb0 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/default.nix
@@ -60,11 +60,11 @@ stdenv.mkDerivation rec {
 
   SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib ";
 
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
     substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
     substituteInPlace configure --replace /usr /no-such-path
-  " + optionalString stdenv.isDarwin ''
+  '' + optionalString stdenv.isDarwin ''
     substituteInPlace configure --replace \
       'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
       'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
@@ -73,9 +73,9 @@ stdenv.mkDerivation rec {
       -lSystem
   '';
 
-  postInstall = "
+  postInstall = ''
     (cd $out/include && ln -s wx-*/* .)
-  ";
+  '';
 
   passthru = {
     inherit compat24 compat26 unicode;
diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
index cee967ef2aa0..14ce23298e61 100644
--- a/pkgs/development/libraries/wxwidgets/3.1/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.1/default.nix
@@ -59,11 +59,11 @@ stdenv.mkDerivation rec {
 
   SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib ";
 
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
     substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
     substituteInPlace configure --replace /usr /no-such-path
-  " + optionalString stdenv.isDarwin ''
+  '' + optionalString stdenv.isDarwin ''
     substituteInPlace configure --replace \
       'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
       'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
@@ -72,9 +72,9 @@ stdenv.mkDerivation rec {
       -lSystem
   '';
 
-  postInstall = "
+  postInstall = ''
     (cd $out/include && ln -s wx-*/* .)
-  ";
+  '';
 
   passthru = {
     inherit compat28 compat30 unicode;
diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 4675a3860549..80534453dee1 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -33,12 +33,18 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "Serves as a complement to the Python standard library by providing a suite of tools to solve many common problems";
-    longDescription = "
-      Monty implements supplementary useful functions for Python that are not part of the
-      standard library. Examples include useful utilities like transparent support for zipped files, useful design
-      patterns such as singleton and cached_class, and many more.
-    ";
+    description = ''
+      Serves as a complement to the Python standard library by providing a suite
+      of tools to solve many common problems
+    '';
+
+    longDescription = ''
+      Monty implements supplementary useful functions for Python that are not
+      part of the standard library. Examples include useful utilities like
+      transparent support for zipped files, useful design patterns such as
+      singleton and cached_class, and many more.
+    '';
+
     homepage = https://github.com/materialsvirtuallab/monty;
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
diff --git a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
index cdc4e6db2c2d..558e739a9bf7 100644
--- a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ unzip ];
 
-  buildCommand = "
+  buildCommand = ''
     unzip $src -d $out
     mv $out/go-agent-${version} $out/go-agent
-  ";
+  '';
 }
diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
index 8982ca5f77ad..d7573865f82e 100644
--- a/pkgs/development/tools/continuous-integration/gocd-server/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
@@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ unzip ];
 
-  buildCommand = "
+  buildCommand = ''
     unzip $src -d $out
     mv $out/go-server-${version} $out/go-server
     mkdir -p $out/go-server/conf
-  ";
+  '';
 }
diff --git a/pkgs/games/opentyrian/default.nix b/pkgs/games/opentyrian/default.nix
index c91f9807581e..7c594c7fed2c 100644
--- a/pkgs/games/opentyrian/default.nix
+++ b/pkgs/games/opentyrian/default.nix
@@ -16,16 +16,17 @@ stdenv.mkDerivation rec {
 
   buildInputs = [SDL SDL_net];
 
-  patchPhase = "
+  patchPhase = ''
     substituteInPlace src/file.c --replace /usr/share $out/share
-  ";
+  '';
+
   buildPhase = "make release";
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/bin
     cp ./opentyrian $out/bin
     mkdir -p $out/share/opentyrian/data
     cp -r $data/* $out/share/opentyrian/data
-  ";
+  '';
 
   meta = {
     description = ''Open source port of the game "Tyrian"'';
diff --git a/pkgs/misc/emulators/bsod/default.nix b/pkgs/misc/emulators/bsod/default.nix
index 8575d654febf..e1d360f8f3c3 100644
--- a/pkgs/misc/emulators/bsod/default.nix
+++ b/pkgs/misc/emulators/bsod/default.nix
@@ -17,11 +17,13 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Blue Screen Of Death emulator for Unix";
-    longDescription = "
+    longDescription = ''
       This program will let you UNIX user experience the authentic
       microsoft windows experience.  Bsod displays the famous windows xp
       blue screen of death on the console.  Errors and drivers causing the
-      error are selected randomly from a large set of examples.";
+      error are selected randomly from a large set of examples.
+    '';
+
     homepage = http://www.vanheusden.com/bsod/;
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.unix;
diff --git a/pkgs/misc/source-and-tags/default.nix b/pkgs/misc/source-and-tags/default.nix
index 7c082cbbbb0f..518c3eb44394 100644
--- a/pkgs/misc/source-and-tags/default.nix
+++ b/pkgs/misc/source-and-tags/default.nix
@@ -53,17 +53,18 @@
                { name = "${deriv.name}_haskell";
                  # tagCmd = "${toString ghcsAndLibs.ghc68.ghc}/bin/hasktags --ignore-close-implementation --ctags `find . -type f -name \"*.*hs\"`; sort tags > \$TAG_FILE"; }
                  # *.*hs.* to catch gtk2hs .hs.pp files
-                 tagCmd = "
-                   srcs=\"`find . -type f -name \"*.*hs\"; find . -type f -name \"*.*hs*\";`\"
-                   [ -z \"$srcs\" ] || {
-                    # without this creating tag files for lifted-base fails
-                    export LC_ALL=en_US.UTF-8
-                    export LANG=en_US.UTF-8
-                    ${if stdenv.isLinux then "export LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive;" else ""}
+                 tagCmd = ''
+                   srcs="$(find . -type f -name "*.*hs"; find . -type f -name "*.*hs*";)"
+                   [ -z "$srcs" ] || {
+                     # without this creating tag files for lifted-base fails
+                     export LC_ALL=en_US.UTF-8
+                     export LANG=en_US.UTF-8
+                     ${if stdenv.isLinux then "export LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive;" else ""}
 
-                    ${toString hasktags}/bin/hasktags --ignore-close-implementation --ctags .
-                    mv tags \$TAG_FILE
-                   }";
+                     ${toString hasktags}/bin/hasktags --ignore-close-implementation --ctags .
+                     mv tags $TAG_FILE
+                   }
+                 '';
               }
           ];
        };
diff --git a/pkgs/os-specific/linux/i810switch/default.nix b/pkgs/os-specific/linux/i810switch/default.nix
index 2f4511bcbc47..de949164da8a 100644
--- a/pkgs/os-specific/linux/i810switch/default.nix
+++ b/pkgs/os-specific/linux/i810switch/default.nix
@@ -5,12 +5,12 @@ stdenv.mkDerivation {
 
   phases = "unpackPhase installPhase";
 
-  installPhase = "
+  installPhase = ''
     sed -i -e 's+/usr++' Makefile
-    sed -i -e 's+^\\(.*putenv(\"PATH=\\).*$+\\1${pciutils}/sbin\");+' i810switch.c
+    sed -i -e 's+^\(.*putenv("PATH=\).*$+\1${pciutils}/sbin");+' i810switch.c
     make clean
-    make install DESTDIR=\${out}
-  ";
+    make install DESTDIR=''${out}
+  '';
 
   src = fetchurl {
     url = http://www16.plala.or.jp/mano-a-mano/i810switch/i810switch-0.6.5.tar.gz;
diff --git a/pkgs/os-specific/linux/libvolume_id/default.nix b/pkgs/os-specific/linux/libvolume_id/default.nix
index 14c152dc10e9..7ab32d4bf0a5 100644
--- a/pkgs/os-specific/linux/libvolume_id/default.nix
+++ b/pkgs/os-specific/linux/libvolume_id/default.nix
@@ -8,15 +8,15 @@ stdenv.mkDerivation {
     sha256 = "029z04vdxxsl8gycm9whcljhv6dy4b12ybsxdb99jr251gl1ifs5";
   };
 
-  preBuild = "
+  preBuild = ''
     makeFlagsArray=(prefix=$out E=echo RANLIB=ranlib INSTALL='install -c')
-  ";
+  '';
 
   # Work around a broken Makefile.
-  postInstall = "
+  postInstall = ''
     rm $out/lib/libvolume_id.so.0
     cp -f libvolume_id.so.0 $out/lib/
-  ";
+  '';
 
   meta = {
     platforms = stdenv.lib.platforms.linux;
diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
index bdb52c0c0916..e28a4234f6b4 100644
--- a/pkgs/os-specific/linux/ndiswrapper/default.nix
+++ b/pkgs/os-specific/linux/ndiswrapper/default.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation {
   # need at least .config and include
   kernel = kernel.dev;
 
-  buildPhase = "
+  buildPhase = ''
     cd ndiswrapper
-    echo make KBUILD=$(echo \$kernel/lib/modules/*/build);
+    echo make KBUILD=$(echo $kernel/lib/modules/*/build);
     echo -n $kernel/lib/modules/*/build > kbuild_path
     export PATH=${kmod}/sbin:$PATH
-    make KBUILD=$(echo \$kernel/lib/modules/*/build);
-  ";
+    make KBUILD=$(echo $kernel/lib/modules/*/build);
+  '';
 
   installPhase = ''
     make install KBUILD=$(cat kbuild_path) DESTDIR=$out
diff --git a/pkgs/os-specific/linux/pam_ldap/default.nix b/pkgs/os-specific/linux/pam_ldap/default.nix
index 5b34a8bc82b5..49d9fb958b04 100644
--- a/pkgs/os-specific/linux/pam_ldap/default.nix
+++ b/pkgs/os-specific/linux/pam_ldap/default.nix
@@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
     substituteInPlace vers_string --replace "cvslib.pl" "./cvslib.pl"
   '';
 
-  preInstall = "
-    substituteInPlace Makefile --replace '-o root -g root' ''
-  ";
+  preInstall = ''
+    substituteInPlace Makefile --replace '-o root -g root' '''
+  '';
 
   nativeBuildInputs = [ perl ];
   buildInputs = [ pam openldap ];
diff --git a/pkgs/os-specific/linux/pcmciautils/default.nix b/pkgs/os-specific/linux/pcmciautils/default.nix
index aeb4d78d0ec4..7830dc24ad8e 100644
--- a/pkgs/os-specific/linux/pcmciautils/default.nix
+++ b/pkgs/os-specific/linux/pcmciautils/default.nix
@@ -44,11 +44,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = https://www.kernel.org/pub/linux/utils/kernel/pcmcia/;
-    longDescription = "
+    longDescription = ''
       PCMCIAutils contains the initialization tools necessary to allow
       the PCMCIA subsystem to behave (almost) as every other
       hotpluggable bus system.
-    ";
+    '';
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.linux;
   };
diff --git a/pkgs/os-specific/windows/wxMSW-2.8/default.nix b/pkgs/os-specific/windows/wxMSW-2.8/default.nix
index 65690af98697..c95a9178b6d4 100644
--- a/pkgs/os-specific/windows/wxMSW-2.8/default.nix
+++ b/pkgs/os-specific/windows/wxMSW-2.8/default.nix
@@ -16,16 +16,16 @@ stdenv.mkDerivation {
     "--with-opengl"
   ];
 
-  preConfigure = "
+  preConfigure = ''
     substituteInPlace configure --replace /usr /no-such-path
-  ";
+  '';
 
   postBuild = "(cd contrib/src && make)";
 
-  postInstall = "
+  postInstall = ''
     (cd contrib/src && make install)
     (cd $out/include && ln -s wx-*/* .)
-  ";
+  '';
 
   passthru = {inherit compat24 compat26 unicode;};
 
diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
index f635c98602d9..911575213805 100644
--- a/pkgs/servers/dict/dictd-db-collector.nix
+++ b/pkgs/servers/dict/dictd-db-collector.nix
@@ -1,72 +1,73 @@
 {stdenv, lib, dict}:
 ({dictlist, allowList ? ["127.0.0.1"], denyList ? []}:
 /*
- dictlist is a list of form 
+ dictlist is a list of form
  [ { filename = /path/to/files/basename;
  name = "name"; } ]
- basename.dict.dz and basename.index should be 
+ basename.dict.dz and basename.index should be
  dict files. Or look below for other options.
  allowList is a list of IP/domain *-wildcarded strings
  denyList is the same..
 */
 
 let
-	link_arguments = map 
-			(x: '' "${x.filename}" '')
-			dictlist; 
-	databases = lib.concatStrings (map (x : 
-		"${x.name}	${x.filename}\n") dictlist);
-	allow = lib.concatStrings (map (x: "allow ${x}\n") allowList);
-	deny = lib.concatStrings (map (x: "deny ${x}\n") denyList);
-	accessSection = "
-		access {
-			${allow}
-			${deny}
-		}
-	";
-	installPhase = ''  
-  	mkdir -p $out/share/dictd
-	cd $out/share/dictd
-	echo "${databases}" >databases.names 
-	echo "${accessSection}" > dictd.conf
-	for j in ${toString link_arguments}; do 
-		name="$(egrep '	'"$j"\$ databases.names)"
-		name=''${name%	$j}
-		if test -d "$j"; then
-			if test -d "$j"/share/dictd ; then
-				echo "Got store path $j"
-				j="$j"/share/dictd 
-			fi
-			echo "Directory reference: $j"
-			i=$(ls "$j""/"*.index)
-			i="''${i%.index}";
-		else
-			i="$j";
-		fi
-		echo "Basename is $i"
-		locale=$(cat "$(dirname "$i")"/locale)
-		base="$(basename "$i")"
-		echo "Locale is $locale"
-		export LC_ALL=$locale 
-		export LANG=$locale 
-		if test -e "$i".dict.dz; then
-			ln -s "$i".dict.dz
-		else
-			cp "$i".dict .
-			dictzip "$base".dict
-		fi
-		ln -s "$i".index .
-		dictfmt_index2word --locale $locale < "$base".index > "$base".word || true
-		dictfmt_index2suffix --locale $locale < "$base".index > "$base".suffix || true
+  link_arguments = map
+      (x: '' "${x.filename}" '')
+      dictlist;
+  databases = lib.concatStrings (map (x:
+    "${x.name}  ${x.filename}\n") dictlist);
+  allow = lib.concatStrings (map (x: "allow ${x}\n") allowList);
+  deny = lib.concatStrings (map (x: "deny ${x}\n") denyList);
+  accessSection = ''
+    access {
+      ${allow}
+      ${deny}
+    }
+  '';
 
-		echo "database $name {" >> dictd.conf
-		echo "  data $out/share/dictd/$base.dict.dz" >> dictd.conf
-		echo "  index $out/share/dictd/$base.index" >> dictd.conf
-		echo "  index_word $out/share/dictd/$base.word" >> dictd.conf
-		echo "  index_suffix $out/share/dictd/$base.suffix" >> dictd.conf
-		echo "}" >> dictd.conf
-	done
-  	'';
+  installPhase = ''
+    mkdir -p $out/share/dictd
+    cd $out/share/dictd
+    echo "${databases}" >databases.names
+    echo "${accessSection}" > dictd.conf
+    for j in ${toString link_arguments}; do
+      name="$(egrep ' '"$j"\$ databases.names)"
+      name=''${name%  $j}
+      if test -d "$j"; then
+        if test -d "$j"/share/dictd ; then
+          echo "Got store path $j"
+          j="$j"/share/dictd
+        fi
+        echo "Directory reference: $j"
+        i=$(ls "$j""/"*.index)
+        i="''${i%.index}";
+      else
+        i="$j";
+      fi
+      echo "Basename is $i"
+      locale=$(cat "$(dirname "$i")"/locale)
+      base="$(basename "$i")"
+      echo "Locale is $locale"
+      export LC_ALL=$locale
+      export LANG=$locale
+      if test -e "$i".dict.dz; then
+        ln -s "$i".dict.dz
+      else
+        cp "$i".dict .
+        dictzip "$base".dict
+      fi
+      ln -s "$i".index .
+      dictfmt_index2word --locale $locale < "$base".index > "$base".word || true
+      dictfmt_index2suffix --locale $locale < "$base".index > "$base".suffix || true
+
+      echo "database $name {" >> dictd.conf
+      echo "  data $out/share/dictd/$base.dict.dz" >> dictd.conf
+      echo "  index $out/share/dictd/$base.index" >> dictd.conf
+      echo "  index_word $out/share/dictd/$base.word" >> dictd.conf
+      echo "  index_suffix $out/share/dictd/$base.suffix" >> dictd.conf
+      echo "}" >> dictd.conf
+    done
+  '';
 
 in
 
diff --git a/pkgs/servers/http/lwan/default.nix b/pkgs/servers/http/lwan/default.nix
index 878211ebf024..db44c2bcf678 100644
--- a/pkgs/servers/http/lwan/default.nix
+++ b/pkgs/servers/http/lwan/default.nix
@@ -18,15 +18,17 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Lightweight high-performance multi-threaded web server";
-    longDescription = "A lightweight and speedy web server with a low memory
-      footprint (~500KiB for 10k idle connections), with minimal system calls and
-      memory allocation.  Lwan contains a hand-crafted HTTP request parser. Files are
-      served using the most efficient way according to their size: no copies between
-      kernel and userland for files larger than 16KiB.  Smaller files are sent using
-      vectored I/O of memory-mapped buffers. Header overhead is considered before
-      compressing small files.  Features include: mustache templating engine and IPv6
-      support.
-    ";
+    longDescription = ''
+      A lightweight and speedy web server with a low memory footprint (~500KiB
+      for 10k idle connections), with minimal system calls and memory
+      allocation.  Lwan contains a hand-crafted HTTP request parser. Files are
+      served using the most efficient way according to their size: no copies
+      between kernel and userland for files larger than 16KiB.  Smaller files
+      are sent using vectored I/O of memory-mapped buffers. Header overhead is
+      considered before compressing small files.  Features include: mustache
+      templating engine and IPv6 support.
+    '';
+
     homepage = "https://lwan.ws/";
     license = licenses.gpl2;
     platforms = platforms.linux;
diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
index 288a2a31ed05..19d5e3eb1e6a 100644
--- a/pkgs/tools/archivers/ctrtool/default.nix
+++ b/pkgs/tools/archivers/ctrtool/default.nix
@@ -15,10 +15,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  installPhase = "
+  installPhase = ''
     mkdir $out/bin -p
     cp ctrtool $out/bin/ctrtool
-  ";
+  '';
 
   meta = with stdenv.lib; {
     license = licenses.mit;
diff --git a/pkgs/tools/graphics/glxinfo/default.nix b/pkgs/tools/graphics/glxinfo/default.nix
index 1f8a98e0296b..5c92ccb7a39d 100644
--- a/pkgs/tools/graphics/glxinfo/default.nix
+++ b/pkgs/tools/graphics/glxinfo/default.nix
@@ -13,16 +13,16 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
-  buildPhase = "
+  buildPhase = ''
     $CC src/xdemos/{glxinfo.c,glinfo_common.c} -o glxinfo -lGL -lX11
     $CC src/xdemos/glxgears.c -o glxgears -lGL -lX11 -lm
     $CC src/egl/opengles2/es2_info.c -o es2_info -lEGL -lGLESv2 -lX11
     $CC src/egl/opengles2/es2gears.c src/egl/eglut/{eglut.c,eglut_x11.c} -o es2gears -Isrc/egl/eglut -lEGL -lGLESv2 -lX11 -lm
-  ";
+  '';
 
-  installPhase = "
+  installPhase = ''
     install -Dm 555 -t $out/bin glx{info,gears} es2{_info,gears}
-  ";
+  '';
 
   meta = with stdenv.lib; {
     description = "Test utilities for OpenGL";
diff --git a/pkgs/tools/misc/bdf2psf/default.nix b/pkgs/tools/misc/bdf2psf/default.nix
index af9ad77bddad..538a3a6a3a31 100644
--- a/pkgs/tools/misc/bdf2psf/default.nix
+++ b/pkgs/tools/misc/bdf2psf/default.nix
@@ -15,11 +15,11 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   unpackPhase = "dpkg-deb -x $src .";
-  installPhase = "
+  installPhase = ''
     substituteInPlace usr/bin/bdf2psf --replace /usr/bin/perl ${perl}/bin/perl
     mv usr/bin .
     cp -r . $out
-  ";
+  '';
 
   meta = with stdenv.lib; {
     description = "BDF to PSF converter";
diff --git a/pkgs/tools/networking/netkit/tftp/default.nix b/pkgs/tools/networking/netkit/tftp/default.nix
index de53cfdd224c..37810ce08565 100644
--- a/pkgs/tools/networking/netkit/tftp/default.nix
+++ b/pkgs/tools/networking/netkit/tftp/default.nix
@@ -12,9 +12,9 @@ stdenv.mkDerivation rec {
     sha256 = "0kfibbjmy85r3k92cdchha78nzb6silkgn1zaq9g8qaf1l0w0hrs";
   };
 
-  preInstall = "
+  preInstall = ''
     mkdir -p $out/man/man{1,8} $out/sbin $out/bin
-  ";
+  '';
 
   meta = {
     description = "Netkit TFTP client and server";
diff --git a/pkgs/tools/text/poedit/default.nix b/pkgs/tools/text/poedit/default.nix
index a5864fbc051c..7393a76e91de 100644
--- a/pkgs/tools/text/poedit/default.nix
+++ b/pkgs/tools/text/poedit/default.nix
@@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ gettext ];
   
-  preConfigure = "
+  preConfigure = ''
     patchShebangs bootstrap
     ./bootstrap
-  ";
+  '';
 
   configureFlags = [
     "--without-cld2"
diff --git a/pkgs/tools/typesetting/tex/lkproof/default.nix b/pkgs/tools/typesetting/tex/lkproof/default.nix
index db0ec6d9bead..20200a7396b8 100644
--- a/pkgs/tools/typesetting/tex/lkproof/default.nix
+++ b/pkgs/tools/typesetting/tex/lkproof/default.nix
@@ -10,10 +10,10 @@ stdenv.mkDerivation {
 
   buildInputs = [ unzip ];
 
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/share/texmf-nix/tex/generic/lkproof
     cp -prd *.sty $out/share/texmf-nix/tex/generic/lkproof
-  ";
+  '';
 
   meta = with stdenv.lib; {
     platforms = platforms.unix;
diff --git a/pkgs/tools/typesetting/tex/pgf/1.x.nix b/pkgs/tools/typesetting/tex/pgf/1.x.nix
index 9215a1e0ac48..98fc084539b3 100644
--- a/pkgs/tools/typesetting/tex/pgf/1.x.nix
+++ b/pkgs/tools/typesetting/tex/pgf/1.x.nix
@@ -10,10 +10,10 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/share/texmf-nix
     cp -prd * $out/share/texmf-nix
-  ";
+  '';
 
   meta = with stdenv.lib; {
     branch = "1";
diff --git a/pkgs/tools/typesetting/tex/pgf/2.x.nix b/pkgs/tools/typesetting/tex/pgf/2.x.nix
index 56e50e444081..a98604887963 100644
--- a/pkgs/tools/typesetting/tex/pgf/2.x.nix
+++ b/pkgs/tools/typesetting/tex/pgf/2.x.nix
@@ -10,10 +10,10 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/share/texmf-nix
     cp -prd * $out/share/texmf-nix
-  ";
+  '';
 
   meta = with stdenv.lib; {
     branch = "2";
diff --git a/pkgs/tools/typesetting/tex/pgf/3.x.nix b/pkgs/tools/typesetting/tex/pgf/3.x.nix
index 0835c7c547df..cddfadc9965b 100644
--- a/pkgs/tools/typesetting/tex/pgf/3.x.nix
+++ b/pkgs/tools/typesetting/tex/pgf/3.x.nix
@@ -19,10 +19,10 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/share/texmf-nix
     cp -prd * $out/share/texmf-nix
-  ";
+  '';
 
   meta = with stdenv.lib; {
     branch = "3";
diff --git a/pkgs/tools/typesetting/tex/pgfplots/default.nix b/pkgs/tools/typesetting/tex/pgfplots/default.nix
index fcdebedb7d87..abc38df47220 100644
--- a/pkgs/tools/typesetting/tex/pgfplots/default.nix
+++ b/pkgs/tools/typesetting/tex/pgfplots/default.nix
@@ -14,10 +14,10 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  installPhase = "
+  installPhase = ''
     mkdir -p $out/share/texmf-nix
     cp -prd * $out/share/texmf-nix
-  ";
+  '';
 
   meta = with stdenv.lib; {
     description = "TeX package to draw plots directly in TeX in two and three dimensions";
