From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] phabricator: use php 5.6
Date: Wed, 23 Nov 2016 17:17:31 +0000
Message-ID: <20659.patch.717dd63dd74b@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/717dd63dd74ba890bc29cc757624b2aeab63f2a6
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phabricator currently is incompatible with PHP 7
---
 nixos/modules/services/misc/phabricator.nix | 32 +++++++++++----------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
index 38a96042139e..3fdabddd1056 100644
--- a/nixos/modules/services/misc/phabricator.nix
+++ b/nixos/modules/services/misc/phabricator.nix
@@ -79,19 +79,21 @@ in {
           };
         };
       };
-      phpfpm.pools.phabricator = {
-        listen = "localhost:9000";
-        extraConfig = ''
-          user = phabricator
-          pm = dynamic
-          pm.max_children = 75
-          pm.start_servers = 10
-          pm.min_spare_servers = 5
-          pm.max_spare_servers = 20
-          pm.max_requests = 500
-          php_admin_value[post_max_size] = 32M
-
-        '';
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
       };
       mysql = {
         enable = true;
@@ -107,7 +109,7 @@ in {
         after = [ "network.target" "mysql.service" "phpfpm.service" ];
         wantedBy = [ "multi-user.target" ];
         path = with pkgs; [
-          php
+          php56
         ];
         script = ''
           mkdir -p /run/phabricator
@@ -137,7 +139,7 @@ in {
         after = [ "network.target" "mysql.service" "phpfpm.service" ];
         wantedBy = [ "multi-user.target" ];
         path = with pkgs; [
-          php git openssh
+          php56 git openssh
         ];
         script = ''
           ${pkgs.phabricator}/phabricator/bin/phd start
