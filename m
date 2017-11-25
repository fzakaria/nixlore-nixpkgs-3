From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] vdr: use dynmic uid and gid allocation
Date: Sat, 25 Nov 2017 22:28:35 +0000
Message-ID: <32050.patch.dbfecd3e9104@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/dbfecd3e9104c32546f35e1967e0483803b89f2f
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix              | 2 --
 nixos/modules/services/hardware/vdr.nix | 5 ++---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d7a9d17c2e60..d9ba2efa0c8a 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -338,7 +338,6 @@
       minetest = 311;
       rss2email = 312;
       cockroachdb = 313;
-      vdr = 314;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -637,7 +636,6 @@
       minetest = 311;
       rss2email = 312;
       cockroachdb = 313;
-      vdr = 314;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
index f22471b7d5d6..af748b781290 100644
--- a/nixos/modules/services/hardware/vdr.nix
+++ b/nixos/modules/services/hardware/vdr.nix
@@ -60,12 +60,11 @@ in {
       };
     };
 
-    users.extraUsers.vdr = {
-      uid = config.ids.uids.vdr;
+    users.users.vdr = {
       group = "vdr";
       home = libDir;
     };
 
-    users.groups.vdr.gid = config.ids.gids.vdr;
+    users.groups.vdr = {};
   };
 }
