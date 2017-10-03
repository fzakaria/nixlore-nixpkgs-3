From: "The-M1k3y" <tobias.eisenhardt@onlinehome.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gogs: fixed user creation if non-default user
Date: Tue, 03 Oct 2017 06:45:51 +0000
Message-ID: <30049.patch.4d7ad9751d89@nixpkgs.nixlore.dev>
In-Reply-To: <30049@nixpkgs.nixlore.dev>
References: <30049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30049/commits/4d7ad9751d89dfa1f1c8d2abd95619d3660e3187
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f2b46cdba7064ba7bb6f24bb0785010a332117c)
---
 nixos/modules/services/misc/gogs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index d6e827a53fdf..cf1fbc7bcfa9 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -240,7 +240,7 @@ in
       };
     };
 
-    users = {
+    users = mkIf (cfg.user == "gogs") {
       extraUsers.gogs = {
         description = "Go Git Service";
         uid = config.ids.uids.gogs;
