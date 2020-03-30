From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/dokuwiki: dokuwiki user
Date: Mon, 30 Mar 2020 11:58:51 +0000
Message-ID: <83769.patch.2b67a89f2900@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769/commits/2b67a89f2900d5089e2992bce8be2e94c130b107
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index d6bd2526509b..c3402ee77fa4 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -7,7 +7,7 @@ let
 
   eachSite = config.services.dokuwiki;
 
-  user = config.services.nginx.user;
+  user = "dokuwiki";
   group = config.services.nginx.group;
 
   dokuwikiAclAuthConfig = cfg: pkgs.writeText "acl.auth.php" ''
@@ -372,5 +372,10 @@ in
       "d ${cfg.stateDir}/tmp 0750 ${user} ${group} - -"
       "C ${cfg.usersFile} 0640 ${user} ${group} - ${pkg hostName cfg}/share/dokuwiki/conf/users.auth.php.dist"
     ]) eachSite);
+
+    users.users.${user} = {
+      group = group;
+      isSystemUser = true;
+    };
   };
 }
