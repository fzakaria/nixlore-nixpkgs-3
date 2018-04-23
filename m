From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Code review: remove static uid and gid.
Date: Mon, 23 Apr 2018 07:55:57 +0000
Message-ID: <39358.patch.bb73d043e70e@nixpkgs.nixlore.dev>
In-Reply-To: <39358@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358/commits/bb73d043e70e39d4256d74ecb25fbfb0dd7206ee
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                           | 2 --
 nixos/modules/services/web-servers/hitch/default.nix | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 1925bbaca3b8..ab3cbcab0646 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -306,7 +306,6 @@
       monero = 287;
       ceph = 288;
       duplicati = 289;
-      hitch = 290;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -581,7 +580,6 @@
       monero = 287;
       ceph = 288;
       duplicati = 289;
-      hitch = 290;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
index 0b8f78db0150..54663082be10 100644
--- a/nixos/modules/services/web-servers/hitch/default.nix
+++ b/nixos/modules/services/web-servers/hitch/default.nix
@@ -102,9 +102,8 @@ with lib;
 
     users.extraUsers.hitch = {
       group = "hitch";
-      uid = config.ids.uids.hitch;
     };
 
-    users.extraGroups.hitch.gid = config.ids.gids.hitch;
+    users.extraGroups.hitch = {};
   };
 }
