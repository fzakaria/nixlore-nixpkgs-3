From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] nixos/mastodon: add package option
Date: Thu, 30 Jan 2020 05:17:28 +0000
Message-ID: <78810.patch.98966469adf5@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/98966469adf5c2284e817860534e55c5449f13f2
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 27 ++++++++++++--------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 19a9b30217dd..58e6f9f6466e 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -302,6 +302,13 @@ in {
         };
       };
 
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.mastodon;
+        defaultText = "pkgs.mastodon";
+        description = "Mastodon package to use.";
+      };
+
       extraConfig = lib.mkOption {
         type = lib.types.attrs;
         default = {};
@@ -360,7 +367,7 @@ in {
         Type = "oneshot";
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = pkgs.mastodon;
+        WorkingDirectory = cfg.package;
         LogsDirectory = "mastodon";
         StateDirectory = "mastodon";
       };
@@ -381,7 +388,7 @@ in {
           rake db:migrate
         fi
       '';
-      path = [ pkgs.mastodon pkgs.postgresql ];
+      path = [ cfg.package pkgs.postgresql ];
       environment = env;
       serviceConfig = {
         Type = "oneshot";
@@ -391,7 +398,7 @@ in {
         PrivateTmp = true;
         LogsDirectory = "mastodon";
         StateDirectory = "mastodon";
-        WorkingDirectory = pkgs.mastodon;
+        WorkingDirectory = cfg.package;
       };
       after = [ "mastodon-init-dirs.service" "network.target" ] ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else []);
       wantedBy = [ "multi-user.target" ];
@@ -412,7 +419,7 @@ in {
         RestartSec = 20;
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = pkgs.mastodon;
+        WorkingDirectory = cfg.package;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         PrivateTmp = true;
         LogsDirectory = "mastodon";
@@ -430,12 +437,12 @@ in {
         PORT = toString(cfg.webPort);
       };
       serviceConfig = {
-        ExecStart = "${pkgs.mastodon}/bin/puma -C config/puma.rb";
+        ExecStart = "${cfg.package}/bin/puma -C config/puma.rb";
         Restart = "always";
         RestartSec = 20;
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = pkgs.mastodon;
+        WorkingDirectory = cfg.package;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         PrivateTmp = true;
         LogsDirectory = "mastodon";
@@ -454,12 +461,12 @@ in {
         PORT = toString(cfg.sidekiqPort);
       };
       serviceConfig = {
-        ExecStart = "${pkgs.mastodon}/bin/sidekiq -c 25 -r ${pkgs.mastodon}";
+        ExecStart = "${cfg.package}/bin/sidekiq -c 25 -r ${cfg.package}";
         Restart = "always";
         RestartSec = 20;
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = pkgs.mastodon;
+        WorkingDirectory = cfg.package;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         PrivateTmp = true;
         LogsDirectory = "mastodon";
@@ -471,7 +478,7 @@ in {
       enable = true;
       recommendedProxySettings = true; # required for redirections to work
       virtualHosts."${cfg.localDomain}" = {
-        root = "${pkgs.mastodon}/public/";
+        root = "${cfg.package}/public/";
         forceSSL = true; # mastodon only supports https
         enableACME = true;
 
@@ -517,7 +524,7 @@ in {
           inherit (cfg) group;
         };
       })
-      (lib.attrsets.setAttrByPath [ cfg.user "packages" ] [ pkgs.mastodon mastodonEnv ])
+      (lib.attrsets.setAttrByPath [ cfg.user "packages" ] [ cfg.package mastodonEnv ])
     ];
 
     users.groups.mastodon = lib.mkIf (cfg.group == "mastodon") { };
