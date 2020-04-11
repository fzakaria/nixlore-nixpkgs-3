From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/redmine: add "prefix", "serverAccessLog" options
Date: Sat, 11 Apr 2020 15:38:19 +0000
Message-ID: <85003.patch.7e1326223450@nixpkgs.nixlore.dev>
In-Reply-To: <85003@nixpkgs.nixlore.dev>
References: <85003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85003/commits/7e13262234500c7a36a7cf0a874e8aa9b227da6a
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, SyslogIdentifier added for the systemd service.
---
 nixos/modules/services/misc/redmine.nix | 29 ++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 3b8c14d196f8..24bc5e6fd9a3 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -39,6 +39,19 @@ let
     ${cfg.extraEnv}
   '';
 
+  configRu = pkgs.writeText "config.ru" ''
+    # This file is used by Rack-based servers to start the application.
+
+    require '${cfg.stateDir}/config/environment'
+    Redmine::Utils::relative_url_root = '${cfg.prefix}'
+    ${optionalString (!cfg.serverAccessLog) ''
+      WEBrick::Config::HTTP[:AccessLog] = [ ]
+    ''}
+    map '${cfg.prefix}' do
+      run Rails.application
+    end
+  '';
+
   unpackTheme = unpack "theme";
   unpackPlugin = unpack "plugin";
   unpack = id: (name: source:
@@ -87,6 +100,18 @@ in
         description = "Port on which Redmine is ran.";
       };
 
+      prefix = mkOption {
+        type = types.str;
+        default = "/";
+        description = "URL prefix where Redmine is served.";
+      };
+
+      serverAccessLog = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable HTTP server access log (written to system journal).";
+      };
+
       stateDir = mkOption {
         type = types.str;
         default = "/var/lib/redmine";
@@ -360,9 +385,11 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
+        SyslogIdentifier = "redmine";
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
-        ExecStart="${bundle} exec rails server webrick -e production -p ${toString cfg.port} -P '${cfg.stateDir}/redmine.pid'";
+        ExecStart="${bundle} exec rails server webrick -e production -p ${toString cfg.port}"
+                  + " -c '${configRu}' -P '${cfg.stateDir}/redmine.pid'";
       };
 
     };
