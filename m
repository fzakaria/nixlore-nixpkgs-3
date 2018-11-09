From: "Michael Raitza" <spacefrogg-github@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/netdata: Add configDir option
Date: Fri, 09 Nov 2018 18:17:57 +0000
Message-ID: <50048.patch.4a3cbefe40af@nixpkgs.nixlore.dev>
In-Reply-To: <50048@nixpkgs.nixlore.dev>
References: <50048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50048/commits/4a3cbefe40af31591e1c406d8298ced15c87b5f2
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 This option makes the complete netdata configuration directory available for
 modification. The default configuration is copied and merged with changes
 defined in the configDir option.
---
 nixos/modules/services/monitoring/netdata.nix | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index edcaa10d969d..fad3ee4b3e24 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -9,10 +9,21 @@ let
     mkdir -p $out/libexec/netdata/plugins.d
     ln -s /run/wrappers/bin/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
   '';
-
+  configDirectory = pkgs.runCommand "netdata-config-d" {} ''
+    mkdir -p $out
+    cp -r ${pkgs.netdata}/etc/netdata/* $out
+    chmod -R +w $out
+    ${concatStringsSep "\n" (mapAttrsToList (file: text: ''
+        mkdir -p $out/$(dirname ${file})
+        cat >$out/${file} <<EOF
+        ${text}
+        EOF
+      '') cfg.configDir)}
+  '';
   localConfig = {
     global = {
       "plugins directory" = "${wrappedPlugins}/libexec/netdata/plugins.d ${pkgs.netdata}/libexec/netdata/plugins.d";
+      "config directory" = "${configDirectory}";
     };
     web = {
       "web files owner" = "root";
@@ -56,7 +67,7 @@ in {
       config = mkOption {
         type = types.attrsOf types.attrs;
         default = {};
-        description = "netdata.conf configuration as nix attributes. cannot be combined with configText.";
+        description = "netdata.conf configuration as nix attributes. Cannot be combined with configText.";
         example = literalExample ''
           global = {
             "debug log" = "syslog";
@@ -65,6 +76,24 @@ in {
           };
         '';
         };
+        configDir = mkOption {
+          type = types.attrsOf types.lines;
+          default = {};
+          description = ''
+            Complete netdata config directory except netdata.conf. Cannot be
+            combined with configText and will be ignored if used together. Each
+            top-level attribute denotes a file in the configuration directory as
+            in environment.etc. Its value is the file content.
+          '';
+          example = literalExample ''
+            "health_alarm_notify.conf" = '''
+              sendmail="/path/to/sendmail"
+            ''';
+            "health.d/apache.conf" = '''
+              template: apache_last_collected_secs
+            ''';
+          '';
+        };
       };
     };
 
