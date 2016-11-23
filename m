From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] phabricator module: move to web-apps
Date: Wed, 23 Nov 2016 17:17:37 +0000
Message-ID: <20659.patch.7d63fb3bfbca@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/7d63fb3bfbcaefeaace6d8c597caab687c8b02a1
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/misc/phabricator.nix   | 157 ------------------
 .../modules/services/web-apps/phabricator.nix | 157 ++++++++++++++++++
 3 files changed, 158 insertions(+), 158 deletions(-)
 delete mode 100644 nixos/modules/services/misc/phabricator.nix
 create mode 100644 nixos/modules/services/web-apps/phabricator.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 044ed551edf6..3ca35930b13c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -259,7 +259,6 @@
   ./services/misc/octoprint.nix
   ./services/misc/packagekit.nix
   ./services/misc/parsoid.nix
-  ./services/misc/phabricator.nix
   ./services/misc/plex.nix
   ./services/misc/redmine.nix
   ./services/misc/rippled.nix
@@ -480,6 +479,7 @@
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/mattermost.nix
+  ./services/web-apps/phabricator.nix
   ./services/web-apps/privacyidea.nix
   ./services/web-apps/pump.io.nix
   ./services/web-apps/tt-rss.nix
diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
deleted file mode 100644
index 3fdabddd1056..000000000000
--- a/nixos/modules/services/misc/phabricator.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.phabricator;
-in {
-  options = {
-    services.phabricator = {
-      enable = mkEnableOption "phabricator";
-
-      serverName = mkOption {
-        type = types.str;
-        example = "phabricator.example.com";
-        description = "Server name for phabricator without URI scheme.";
-      };
-
-      forceSSL = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enables TLS on the nginx vhost and redirects to it.";
-      };
-
-      baseURI = mkOption {
-        type = types.str;
-        example = "https://phabricator.example.com";
-        description = "Base URI for phabricator.";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = [];
-
-    # Redis is required for the sidekiq queue runner.
-    # services.redis.enable = mkDefault true;
-    # We use postgres as the main data store.
-    # services.postgresql.enable = mkDefault true;
-    # Use postfix to send out mails.
-    # services.postfix.enable = mkDefault true;
-
-    users.extraUsers = {
-      phabricator = {
-        group = "phabricator";
-        uid = config.ids.uids.phabricator;
-      };
-    };
-
-    users.extraGroups = {
-      phabricator = {
-        gid = config.ids.gids.phabricator;
-      };
-    };
-
-    services = {
-      nginx = {
-        enable = true;
-        virtualHosts = {
-          ${cfg.serverName} = {
-            root = "${pkgs.phabricator}/phabricator/webroot";
-            forceSSL = cfg.forceSSL;
-            locations = {
-              "/" = {
-                index = "index.php";
-                extraConfig = ''
-                  rewrite ^/(.*)$ /index.php?__path__=/$1 last;
-                '';
-              };
-              "= /favicon.ico" = {
-                tryFiles = "$uri =204";
-              };
-              "/index.php" = {
-                extraConfig = ''
-                  fastcgi_pass   localhost:9000;
-                  fastcgi_index   index.php;
-                '';
-              };
-            };
-          };
-        };
-      };
-      phpfpm = {
-        phpPackage = pkgs.php56;
-        pools.phabricator = {
-          listen = "localhost:9000";
-          extraConfig = ''
-            user = phabricator
-            pm = dynamic
-            pm.max_children = 75
-            pm.start_servers = 10
-            pm.min_spare_servers = 5
-            pm.max_spare_servers = 20
-            pm.max_requests = 500
-            php_admin_value[post_max_size] = 32M
-          '';
-        };
-      };
-      mysql = {
-        enable = true;
-        package = pkgs.mysql;
-      };
-      postfix.enable = mkDefault true;
-    };
-
-    systemd.services = {
-      phabricator = let 
-        baseURI = "http${optionalString cfg.forceSSL "s"}://${cfg.serverName}";
-      in {
-        after = [ "network.target" "mysql.service" "phpfpm.service" ];
-        wantedBy = [ "multi-user.target" ];
-        path = with pkgs; [
-          php56
-        ];
-        script = ''
-          mkdir -p /run/phabricator
-          ln -sf /var/lib/phabricator/conf /run/phabricator/conf
-          mkdir -p /var/lib/phabricator/repo
-          if [[ ! -d /var/lib/phabricator/conf ]]; then
-            mkdir -p /var/lib/phabricator/conf
-            cp -r ${pkgs.phabricator}/phabricator/conf.dist/* /var/lib/phabricator/conf
-            chown -R phabricator /var/lib/phabricator
-          fi
-          ${pkgs.phabricator}/phabricator/bin/storage upgrade --force  # otherwise needs nginx disabled
-          ${pkgs.phabricator}/phabricator/bin/config set phabricator.base-uri '${baseURI}'
-          ${pkgs.phabricator}/phabricator/bin/config set environment.append-paths \
-            '[ "${pkgs.which}/bin", "${pkgs.diffutils}/bin", "${pkgs.pythonPackages.pygments}/bin",
-               "${pkgs.git}/bin" ]'
-          ${pkgs.phabricator}/phabricator/bin/config set pygments.enabled true
-          ${pkgs.phabricator}/phabricator/bin/config set phabricator.timezone 'Europe/Berlin'
-          ${pkgs.phabricator}/phabricator/bin/config set repository.default-local-path /var/lib/phabricator/repo
-        '';
-
-        serviceConfig = {
-          Type = "oneshot";
-        };
-      };
-
-      phd = {
-        after = [ "network.target" "mysql.service" "phpfpm.service" ];
-        wantedBy = [ "multi-user.target" ];
-        path = with pkgs; [
-          php56 git openssh
-        ];
-        script = ''
-          ${pkgs.phabricator}/phabricator/bin/phd start
-        '';
-
-        serviceConfig = {
-          Type = "oneshot";
-          ExecStop = ''${pkgs.phabricator}/phabricator/bin/phd stop'';
-          RemainAfterExit = "yes";
-          User = "phabricator";
-        };
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/web-apps/phabricator.nix b/nixos/modules/services/web-apps/phabricator.nix
new file mode 100644
index 000000000000..3fdabddd1056
--- /dev/null
+++ b/nixos/modules/services/web-apps/phabricator.nix
@@ -0,0 +1,157 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.phabricator;
+in {
+  options = {
+    services.phabricator = {
+      enable = mkEnableOption "phabricator";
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
+
+      baseURI = mkOption {
+        type = types.str;
+        example = "https://phabricator.example.com";
+        description = "Base URI for phabricator.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [];
+
+    # Redis is required for the sidekiq queue runner.
+    # services.redis.enable = mkDefault true;
+    # We use postgres as the main data store.
+    # services.postgresql.enable = mkDefault true;
+    # Use postfix to send out mails.
+    # services.postfix.enable = mkDefault true;
+
+    users.extraUsers = {
+      phabricator = {
+        group = "phabricator";
+        uid = config.ids.uids.phabricator;
+      };
+    };
+
+    users.extraGroups = {
+      phabricator = {
+        gid = config.ids.gids.phabricator;
+      };
+    };
+
+    services = {
+      nginx = {
+        enable = true;
+        virtualHosts = {
+          ${cfg.serverName} = {
+            root = "${pkgs.phabricator}/phabricator/webroot";
+            forceSSL = cfg.forceSSL;
+            locations = {
+              "/" = {
+                index = "index.php";
+                extraConfig = ''
+                  rewrite ^/(.*)$ /index.php?__path__=/$1 last;
+                '';
+              };
+              "= /favicon.ico" = {
+                tryFiles = "$uri =204";
+              };
+              "/index.php" = {
+                extraConfig = ''
+                  fastcgi_pass   localhost:9000;
+                  fastcgi_index   index.php;
+                '';
+              };
+            };
+          };
+        };
+      };
+      phpfpm = {
+        phpPackage = pkgs.php56;
+        pools.phabricator = {
+          listen = "localhost:9000";
+          extraConfig = ''
+            user = phabricator
+            pm = dynamic
+            pm.max_children = 75
+            pm.start_servers = 10
+            pm.min_spare_servers = 5
+            pm.max_spare_servers = 20
+            pm.max_requests = 500
+            php_admin_value[post_max_size] = 32M
+          '';
+        };
+      };
+      mysql = {
+        enable = true;
+        package = pkgs.mysql;
+      };
+      postfix.enable = mkDefault true;
+    };
+
+    systemd.services = {
+      phabricator = let 
+        baseURI = "http${optionalString cfg.forceSSL "s"}://${cfg.serverName}";
+      in {
+        after = [ "network.target" "mysql.service" "phpfpm.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [
+          php56
+        ];
+        script = ''
+          mkdir -p /run/phabricator
+          ln -sf /var/lib/phabricator/conf /run/phabricator/conf
+          mkdir -p /var/lib/phabricator/repo
+          if [[ ! -d /var/lib/phabricator/conf ]]; then
+            mkdir -p /var/lib/phabricator/conf
+            cp -r ${pkgs.phabricator}/phabricator/conf.dist/* /var/lib/phabricator/conf
+            chown -R phabricator /var/lib/phabricator
+          fi
+          ${pkgs.phabricator}/phabricator/bin/storage upgrade --force  # otherwise needs nginx disabled
+          ${pkgs.phabricator}/phabricator/bin/config set phabricator.base-uri '${baseURI}'
+          ${pkgs.phabricator}/phabricator/bin/config set environment.append-paths \
+            '[ "${pkgs.which}/bin", "${pkgs.diffutils}/bin", "${pkgs.pythonPackages.pygments}/bin",
+               "${pkgs.git}/bin" ]'
+          ${pkgs.phabricator}/phabricator/bin/config set pygments.enabled true
+          ${pkgs.phabricator}/phabricator/bin/config set phabricator.timezone 'Europe/Berlin'
+          ${pkgs.phabricator}/phabricator/bin/config set repository.default-local-path /var/lib/phabricator/repo
+        '';
+
+        serviceConfig = {
+          Type = "oneshot";
+        };
+      };
+
+      phd = {
+        after = [ "network.target" "mysql.service" "phpfpm.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [
+          php56 git openssh
+        ];
+        script = ''
+          ${pkgs.phabricator}/phabricator/bin/phd start
+        '';
+
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStop = ''${pkgs.phabricator}/phabricator/bin/phd stop'';
+          RemainAfterExit = "yes";
+          User = "phabricator";
+        };
+      };
+    };
+  };
+}
