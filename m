From: "Christopher Singley" <csingley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] Moved rtorrent uid/gid to misc/ids.nix
Date: Fri, 27 Oct 2017 04:23:32 +0000
Message-ID: <30850.patch.3f8ab2b99841@nixpkgs.nixlore.dev>
In-Reply-To: <30850@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850/commits/3f8ab2b99841b21dc5c569505aac006450a039d5
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  | 2 ++
 nixos/modules/services/torrent/rtorrent.nix | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 508a76d3cab5..67272a869476 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -296,6 +296,7 @@
       clickhouse = 278;
       rslsync = 279;
       minio = 280;
+      rtorrent = 281;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -561,6 +562,7 @@
       clickhouse = 278;
       rslsync = 279;
       minio = 280;
+      rtorrent = 281;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index c20c182b81ba..a0caea232f56 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -74,11 +74,12 @@ in
 
   config = mkIf (cfg.enable || cfg.install) {
     users.groups = mkIf (cfg.enable && cfg.group == "rtorrent") {
-      rtorrent = { gid = 276; };
+      rtorrent.gid = config.ids.gids.rtorrent; 
     };
     users.extraUsers = mkIf (cfg.enable && cfg.user == "rtorrent") {
       rtorrent = {
-        uid = 276; group = cfg.group;
+        uid = config.ids.uids.rtorrent;
+        group = cfg.group;
         shell = pkgs.bashInteractive;
         home = cfg.dataDir;
         createHome = true;
