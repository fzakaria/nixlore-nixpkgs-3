From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lighttpd/nextcloud: run as 'nextcloud' user
Date: Wed, 19 Oct 2016 19:41:14 +0000
Message-ID: <19703.patch.3c3bd649906f@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703/commits/3c3bd649906f4b2df0d31162f42c99df21735742
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of the 'lighttpd' user. The result is better damage control in
case of a security breach.

/var/lib/nextcloud is now owned by nextcloud:nextcloud. lighttpd is
added to the nextcloud group so that it can read the web application
files, but not the user data (unless I made a mistake).
---
 nixos/modules/misc/ids.nix                    |  2 ++
 .../web-servers/lighttpd/nextcloud.nix        | 30 +++++++++++++------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d51b29b99dae..94b914b2e217 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -288,6 +288,7 @@
       kresd = 270;
       rpc = 271;
       geoip = 272;
+      nextcloud = 273;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -545,6 +546,7 @@
       kresd = 270;
       #rpc = 271; # unused
       #geoip = 272; # unused
+      nextcloud = 273;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/web-servers/lighttpd/nextcloud.nix b/nixos/modules/services/web-servers/lighttpd/nextcloud.nix
index 105e22165c25..305fc67ebcac 100644
--- a/nixos/modules/services/web-servers/lighttpd/nextcloud.nix
+++ b/nixos/modules/services/web-servers/lighttpd/nextcloud.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.services.lighttpd.nextcloud;
   phpfpmSocketName = "/run/phpfpm/nextcloud.sock";
+  phpfpmUser = "nextcloud";
+  phpfpmGroup = "nextcloud";
 in
 {
   options.services.lighttpd.nextcloud = {
@@ -56,13 +58,13 @@ in
         ${pkgs.rsync}/bin/rsync -a --checksum "${cfg.package}/" "${cfg.installPrefix}/"
 
         mkdir -p "${cfg.installPrefix}/data"
-        chown -R lighttpd:lighttpd "${cfg.installPrefix}"
-        chmod 775 "${cfg.installPrefix}"
-        chmod 770 "${cfg.installPrefix}/data"
-        chmod 770 "${cfg.installPrefix}/apps"
-        chmod 770 "${cfg.installPrefix}/config"
-        chmod 660 "${cfg.installPrefix}/.user.ini"
-        chmod 660 "${cfg.installPrefix}/.htaccess"
+        chown -R ${phpfpmUser}:${phpfpmUser} "${cfg.installPrefix}"
+        chmod 755 "${cfg.installPrefix}"
+        chmod 700 "${cfg.installPrefix}/data"
+        chmod 750 "${cfg.installPrefix}/apps"
+        chmod 700 "${cfg.installPrefix}/config"
+        chmod 600 "${cfg.installPrefix}/.user.ini"
+        chmod 600 "${cfg.installPrefix}/.htaccess"
       '';
 
     services.lighttpd = {
@@ -101,9 +103,10 @@ in
     services.phpfpm.poolConfigs = {
       nextcloud = ''
         listen = ${phpfpmSocketName}
+        listen.owner = lighttpd
         listen.group = lighttpd
-        user = lighttpd
-        group = lighttpd
+        user = ${phpfpmUser}
+        group = ${phpfpmGroup}
         pm = dynamic
         pm.max_children = 75
         pm.start_servers = 10
@@ -113,6 +116,15 @@ in
       '';
     };
 
+    users.extraUsers.lighttpd.extraGroups = [ phpfpmGroup ];
+
+    users.extraUsers."${phpfpmUser}" = {
+      group = phpfpmGroup;
+      description = "Nextcloud server user";
+      uid = config.ids.uids."${phpfpmUser}";
+    };
+
+    users.extraGroups."${phpfpmGroup}".gid = config.ids.gids."${phpfpmGroup}";
   };
 
 }
