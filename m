From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] phabricator module: WIP
Date: Fri, 07 Oct 2016 08:53:21 +0000
Message-ID: <19319.patch.edd10c1a6ac5@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/edd10c1a6ac59dc9082a92a0f794862a3ce3a14a
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   2 +-
 nixos/modules/services/misc/phabricator.nix | 135 ++++++++++++++++++++
 nixos/modules/services/misc/phd.nix         |  52 --------
 pkgs/misc/phabricator/default.nix           |  47 ++++---
 4 files changed, 167 insertions(+), 69 deletions(-)
 create mode 100644 nixos/modules/services/misc/phabricator.nix
 delete mode 100644 nixos/modules/services/misc/phd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1a1b6c0f3240..dc7acde064ca 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -256,7 +256,7 @@
   ./services/misc/octoprint.nix
   ./services/misc/packagekit.nix
   ./services/misc/parsoid.nix
-  ./services/misc/phd.nix
+  ./services/misc/phabricator.nix
   ./services/misc/plex.nix
   ./services/misc/redmine.nix
   ./services/misc/rippled.nix
diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
new file mode 100644
index 000000000000..2ff7e1fef4aa
--- /dev/null
+++ b/nixos/modules/services/misc/phabricator.nix
@@ -0,0 +1,135 @@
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
+    # users.extraUsers = [
+    #   { name = cfg.user;
+    #     group = cfg.group;
+    #     home = "${cfg.statePath}/home";
+    #     shell = "${pkgs.bash}/bin/bash";
+    #     uid = config.ids.uids.gitlab;
+    #   }
+    # ];
+
+    # users.extraGroups = [
+    #   { name = cfg.group;
+    #     gid = config.ids.gids.gitlab;
+    #   }
+    # ];
+
+    services = {
+      nginx = {
+        enable = true;
+        virtualHosts = {
+          "phabricator.localhost" = {
+            root = "${pkgs.phabricator}/phabricator/webroot";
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
+      phpfpm.pools.www = {
+        listen = "localhost:9000";
+        extraConfig = ''
+          user = nobody
+          pm = dynamic
+          pm.max_children = 75
+          pm.start_servers = 10
+          pm.min_spare_servers = 5
+          pm.max_spare_servers = 20
+          pm.max_requests = 500
+          php_admin_value[post_max_size] = 32M
+
+        '';
+      };
+      mysql = {
+        enable = true;
+        package = pkgs.mysql;
+      };
+      postfix.enable = true;
+    };
+
+    systemd.services = {
+      phabricator = {
+        after = [ "network.target" "mysql.service" "phpfpm.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [
+          php
+        ];
+        script = ''
+          mkdir -p /run/phabricator
+          ln -sf /var/lib/phabricator/conf /run/phabricator/conf
+          mkdir -p /var/lib/phabricator/repo
+          if [[ ! -d /var/lib/phabricator/conf ]]; then
+            mkdir -p /var/lib/phabricator/conf
+            cp -r ${pkgs.phabricator}/phabricator/conf.dist/* /var/lib/phabricator/conf
+            chown -R nobody /var/lib/phabricator
+          fi
+          ${pkgs.phabricator}/phabricator/bin/storage upgrade --force  # otherwise needs nginx disabled
+          ${pkgs.phabricator}/phabricator/bin/config set phabricator.base-uri 'http://phabricator.localhost/'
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
+          php git
+        ];
+        script = ''
+          ${pkgs.phabricator}/phabricator/bin/phd start
+        '';
+
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStop = ''${pkgs.phabricator}/phabricator/bin/phd stop'';
+          RemainAfterExit = "yes";
+        };
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/phd.nix b/nixos/modules/services/misc/phd.nix
deleted file mode 100644
index e605ce5de16e..000000000000
--- a/nixos/modules/services/misc/phd.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.services.phd;
-
-in
-
-{
-
-  ###### interface
-
-  options = {
-
-    services.phd = {
-
-      enable = mkOption {
-        default = false;
-        description = "
-          Enable daemons for phabricator.
-        ";
-      };
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-
-    systemd.services.phd = {
-      path = [ pkgs.phabricator pkgs.php pkgs.mercurial pkgs.git pkgs.subversion ];
-
-      after = [ "httpd.service" ];
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        ExecStart = "${pkgs.phabricator}/phabricator/bin/phd start";
-        ExecStop = "${pkgs.phabricator}/phabricator/bin/phd stop";
-        User = "wwwrun";
-        RestartSec = "30s";
-        Restart = "always";
-        StartLimitInterval = "1m";
-      };
-    };
-
-  };
-
-}
diff --git a/pkgs/misc/phabricator/default.nix b/pkgs/misc/phabricator/default.nix
index 435cf2e0c9a7..5a71a19148d3 100644
--- a/pkgs/misc/phabricator/default.nix
+++ b/pkgs/misc/phabricator/default.nix
@@ -1,29 +1,44 @@
-{ stdenv, fetchgit, pkgs, ...  }:
+{ stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  version = "2014-07-16";
+  version = "2016-08-25";
   name = "phabricator-${version}";
-  srcLibphutil = pkgs.fetchgit {
-      url = git://github.com/facebook/libphutil.git;
-      rev = "48a04395363d6c1dd9f66057bd11fd70d4665ba9";
-      sha256 = "198w4kq86py31m86sgpinz2va3m9j8k92q2pa2qzzi0lyf1sb8c3";
+
+  src = fetchFromGitHub {
+    owner = "phacility";
+    repo = "phabricator";
+    rev = "d135b3f2d56f0ecc4c3c184ed18fdb13cc063e13";
+    sha256 = "1m4kr63i4ym2yz1sfckik97zqyd61lw1p7djagyk3jqiz1j09233";
   };
-  srcArcanist = pkgs.fetchgit {
-      url = git://github.com/facebook/arcanist.git;
-      rev = "97501da16416fbfdc6e84bd60abcbf5ad9506225";
-      sha256 = "1afn25db4pv3amjh06p8jk3s14i5139n59zk3h4awk84d2nj1kzk";
+
+  srcLibphutil = fetchFromGitHub {
+    owner = "phacility";
+    repo = "libphutil";
+    rev = "5fd1af8b4f2b9631e2ceb06bd88d21f2416123c2";
+    sha256 = "06zkfkgwni8prr3cnsbf1h4s30k4v00y8ll1bcl6282xynnh3gf6";
   };
-  srcPhabricator = pkgs.fetchgit {
-      url = git://github.com/phacility/phabricator.git;
-      rev = "7ac5abb97934f7399b67762aa98f59f667711bf3";
-      sha256 = "1hk6fnvdfn5w82wnprjdkjm8akzw3zfqm460cjqd8v3q5n21ddpf";
+
+  srcArcanist = fetchFromGitHub {
+    owner = "phacility";
+    repo = "arcanist";
+    rev = "89e8b48523844cc3eff8b775f8fae49e85f8fc22";
+    sha256 = "00h7rs6iwi72jhcs553yp8xv9yl3isjdzdsbkdnz55nhv4nzhbi1";
   };
 
-  buildCommand = ''
+  buildPhase = ''
+    substituteInPlace externals/phpmailer/class.phpmailer.php \
+      --replace /usr/sbin/sendmail /var/setuid-wrappers/sendmail
+    substituteInPlace externals/phpmailer/class.phpmailer-lite.php \
+      --replace /usr/sbin/sendmail /var/setuid-wrappers/sendmail
+  '';
+
+  installPhase = ''
     mkdir -p $out
     cp -R ${srcLibphutil} $out/libphutil
     cp -R ${srcArcanist} $out/arcanist
-    cp -R ${srcPhabricator} $out/phabricator
+    cp -R . $out/phabricator
+    mv $out/phabricator/conf $out/phabricator/conf.dist
+    ln -sf /run/phabricator/conf $out/phabricator/conf
   '';
 
   meta = {
