From: "The-M1k3y" <tobias.eisenhardt@onlinehome.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gogs: fixed user creation if non-default user
Date: Mon, 02 Oct 2017 14:02:23 +0000
Message-ID: <30020.patch.0f2b46cdba70@nixpkgs.nixlore.dev>
In-Reply-To: <30020@nixpkgs.nixlore.dev>
References: <30020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30020/commits/0f2b46cdba7064ba7bb6f24bb0785010a332117c
X-GitHub-Login: The-M1k3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
