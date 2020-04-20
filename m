From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] rutorrent: fix name capitalization
Date: Mon, 20 Apr 2020 14:12:23 +0000
Message-ID: <85613.patch.d87fd42abf1a@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/d87fd42abf1ad5c032aaccaab574e839275bd464
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index 821def1b7e96..d54e22cfb8bd 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -19,24 +19,24 @@ let
 in {
   options = {
     services.rutorrent = {
-      enable = mkEnableOption "rutorrent";
+      enable = mkEnableOption "ruTorrent";
 
       hostName = mkOption {
         type = types.str;
-        description = "FQDN for the rutorrent instance.";
+        description = "FQDN for the ruTorrent instance.";
       };
 
       dataDir = mkOption {
         type = types.str;
         default = "/var/lib/rutorrent";
-        description = "Storage path of rutorrent.";
+        description = "Storage path of ruTorrent.";
       };
 
       user = mkOption {
         type = types.str;
         default = "rutorrent";
         description = ''
-          User which runs the rutorrent service.
+          User which runs the ruTorrent service.
         '';
       };
 
@@ -44,7 +44,7 @@ in {
         type = types.str;
         default = "rutorrent";
         description = ''
-          Group which runs the rutorrent service.
+          Group which runs the ruTorrent service.
         '';
       };
 
@@ -78,7 +78,7 @@ in {
           "pm.max_requests" = 500;
         };
         description = ''
-          Options for rutorrent's PHP pool. See the documentation on <literal>php-fpm.conf</literal> for details on configuration directives.
+          Options for ruTorrent's PHP pool. See the documentation on <literal>php-fpm.conf</literal> for details on configuration directives.
         '';
       };
 
@@ -227,7 +227,7 @@ in {
           home = cfg.dataDir;
           group = cfg.group;
           extraGroups = [ config.services.rtorrent.group ];
-          description = "rutorrent Daemon user";
+          description = "ruTorrent Daemon user";
           isSystemUser = true;
         };
 
