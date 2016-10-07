From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] phabricator module: make more configurable
Date: Fri, 07 Oct 2016 08:53:23 +0000
Message-ID: <19319.patch.f09a3d2ecd93@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/f09a3d2ecd93a8387fe7c410de018e4961d2eb13
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  |  2 +
 nixos/modules/services/misc/phabricator.nix | 54 +++++++++++++--------
 2 files changed, 36 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 34d8e17d57e0..e21d0c75dff5 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -275,6 +275,7 @@
       gocd-server = 252;
       terraria = 253;
       mattermost = 254;
+      phabricator = 255;
 
       prometheus = 999;
 
@@ -522,6 +523,7 @@
       gocd-server = 252;
       terraria = 253;
       mattermost = 254;
+      phabricator = 255;
 
       prometheus = 999;
 
diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
index 2ff7e1fef4aa..70f5909638f6 100644
--- a/nixos/modules/services/misc/phabricator.nix
+++ b/nixos/modules/services/misc/phabricator.nix
@@ -8,6 +8,18 @@ in {
   options = {
     services.phabricator = {
       enable = mkEnableOption "phabricator";
+
+      serverName = mkOption {
+        type = types.str;
+        example = "phabricator.example.com";
+        description = "Server name for phabricator without URI scheme.";
+      };
+
+      forceSSL = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enables TLS on the nginx vhost and redirects to it.";
+      };
     };
   };
 
@@ -21,27 +33,26 @@ in {
     # Use postfix to send out mails.
     # services.postfix.enable = mkDefault true;
 
-    # users.extraUsers = [
-    #   { name = cfg.user;
-    #     group = cfg.group;
-    #     home = "${cfg.statePath}/home";
-    #     shell = "${pkgs.bash}/bin/bash";
-    #     uid = config.ids.uids.gitlab;
-    #   }
-    # ];
+    users.extraUsers = {
+      phabricator = {
+        group = "phabricator";
+        uid = config.ids.uids.phabricator;
+      };
+    };
 
-    # users.extraGroups = [
-    #   { name = cfg.group;
-    #     gid = config.ids.gids.gitlab;
-    #   }
-    # ];
+    users.extraGroups = {
+      phabricator = {
+        gid = config.ids.gids.phabricator;
+      };
+    };
 
     services = {
       nginx = {
         enable = true;
         virtualHosts = {
-          "phabricator.localhost" = {
+          ${cfg.serverName} = {
             root = "${pkgs.phabricator}/phabricator/webroot";
+            forceSSL = cfg.forceSSL;
             locations = {
               "/" = {
                 index = "index.php";
@@ -62,10 +73,10 @@ in {
           };
         };
       };
-      phpfpm.pools.www = {
+      phpfpm.pools.phabricator = {
         listen = "localhost:9000";
         extraConfig = ''
-          user = nobody
+          user = phabricator
           pm = dynamic
           pm.max_children = 75
           pm.start_servers = 10
@@ -80,11 +91,13 @@ in {
         enable = true;
         package = pkgs.mysql;
       };
-      postfix.enable = true;
+      postfix.enable = mkDefault true;
     };
 
     systemd.services = {
-      phabricator = {
+      phabricator = let 
+        baseURI = "http${optionalString cfg.forceSSL "s"}://${cfg.serverName}";
+      in {
         after = [ "network.target" "mysql.service" "phpfpm.service" ];
         wantedBy = [ "multi-user.target" ];
         path = with pkgs; [
@@ -97,10 +110,10 @@ in {
           if [[ ! -d /var/lib/phabricator/conf ]]; then
             mkdir -p /var/lib/phabricator/conf
             cp -r ${pkgs.phabricator}/phabricator/conf.dist/* /var/lib/phabricator/conf
-            chown -R nobody /var/lib/phabricator
+            chown -R phabricator /var/lib/phabricator
           fi
           ${pkgs.phabricator}/phabricator/bin/storage upgrade --force  # otherwise needs nginx disabled
-          ${pkgs.phabricator}/phabricator/bin/config set phabricator.base-uri 'http://phabricator.localhost/'
+          ${pkgs.phabricator}/phabricator/bin/config set phabricator.base-uri '${baseURI}'
           ${pkgs.phabricator}/phabricator/bin/config set environment.append-paths \
             '[ "${pkgs.which}/bin", "${pkgs.diffutils}/bin", "${pkgs.pythonPackages.pygments}/bin",
                "${pkgs.git}/bin" ]'
@@ -128,6 +141,7 @@ in {
           Type = "oneshot";
           ExecStop = ''${pkgs.phabricator}/phabricator/bin/phd stop'';
           RemainAfterExit = "yes";
+          User = "phabricator";
         };
       };
     };
