From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] sal/influxdb: fix users
Date: Sat, 06 Dec 2014 17:48:08 +0000
Message-ID: <5246.patch.7bf29eaba3f8@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/7bf29eaba3f8341312bd30bca44d33f6a4bbc72b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 services/databases/influxdb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/services/databases/influxdb.nix b/services/databases/influxdb.nix
index 628a05dd97e7..bc3ba4aabb69 100644
--- a/services/databases/influxdb.nix
+++ b/services/databases/influxdb.nix
@@ -240,13 +240,13 @@ in
       inherit (cfg) user group;
     };
 
-    users.extraUsers = mkIf (cfg.user == "influxdb") {
+    users.extraUsers.influxdb = mkIf (cfg.user == "influxdb") {
       name = "influxdb";
       uid = config.ids.uids.influxdb;
       description = "Influxdb daemon user";
     };
 
-    users.extraGroups = mkIf (cfg.group == "influxdb") {
+    users.extraGroups.influxdb = mkIf (cfg.group == "influxdb") {
       name = "influxdb";
       gid = config.ids.gids.influxdb;
     };
