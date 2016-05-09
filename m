From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] add mongodb role stub
Date: Mon, 09 May 2016 09:37:14 +0000
Message-ID: <15317.patch.4b8b9d926f33@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/4b8b9d926f33e677f358e508216a45b86df9290f
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/default.nix |  1 +
 nixos/modules/flyingcircus/roles/mongodb.nix | 71 ++++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/flyingcircus/roles/mongodb.nix

diff --git a/nixos/modules/flyingcircus/roles/default.nix b/nixos/modules/flyingcircus/roles/default.nix
index e0e9ddb51c60..686178f51243 100644
--- a/nixos/modules/flyingcircus/roles/default.nix
+++ b/nixos/modules/flyingcircus/roles/default.nix
@@ -19,6 +19,7 @@ in
      ./dovecot.nix
      ./generic.nix
      ./haproxy.nix
+     ./mongodb.nix
      ./mysql.nix
      ./nginx.nix
      ./postgresql.nix
diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
new file mode 100644
index 000000000000..4523d68c478f
--- /dev/null
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -0,0 +1,71 @@
+{ config, lib, pkgs, ... }: with lib;
+
+let
+  cfg = config.flyingcircus;
+  fclib = import ../lib;
+
+  listen_addresses = fclib.listenAddresses config "ethsrv";
+
+  local_config_path = /etc/local/mongodb/mongodb.conf;
+
+  local_config =
+    if pathExists local_config_path
+    then builtins.readFile  local_config_path
+    else "";
+
+in
+{
+  options = {
+
+    flyingcircus.roles.mongodb = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the Flying Circus MongoDB role.";
+      };
+    };
+
+  };
+
+  config = mkIf cfg.roles.mongodb.enable {
+
+  services.mongodb.enable = true;
+  services.mongodb.dbpath = "/srv/mongodb";
+  services.mongodb.bind_ip = concatStringsSep "," listen_addresses;
+  services.mongodb.extraConfig =
+    ''
+    ipv6 = true
+    '';
+
+    users.users.mongodb = {
+      shell = "/run/current-system/sw/bin/bash";
+      home = "/srv/mongodb";
+    };
+    system.activationScripts.flyingcircus_mongodb = ''
+      install -d -o ${toString config.ids.uids.mongodb} /srv/mongodb
+      install -d -o ${toString config.ids.uids.mongodb} -g service /etc/local/mongodb
+    '';
+    security.sudo.extraConfig = ''
+      # Service users may switch to the mongodb system user
+      %sudo-srv ALL=(mongodb) ALL
+      %service ALL=(mongodb) ALL
+      %sensuclient ALL=(mongodb) ALL
+    '';
+
+
+    environment.etc."local/mongodb/README.txt".text = ''
+        Put your local mongodb configuration into `mongodb.conf` here.
+        It will be joined with the basic config.
+        '';
+
+
+    # flyingcircus.services.sensu-client.checks = {
+    #   postgresql = {
+    #     notification = "PostgreSQL alive";
+    #     command =  "/var/setuid-wrappers/sudo -u postgres check-postgres-alive.rb -d postgres";
+    #   };
+    # };
+
+  };
+
+}
