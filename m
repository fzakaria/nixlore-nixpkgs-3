From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/dokuwiki: add assertion for usersFile
Date: Mon, 30 Mar 2020 11:58:48 +0000
Message-ID: <83769.patch.0228046eec7c@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769/commits/0228046eec7ce930d6532e205ad92435a2983f98
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 7587c744ad51..fa7462a97bdb 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -278,6 +278,10 @@ in
     {
       assertion = cfg.usersFile != null -> cfg.aclUse != false;
       message = "services.dokuwiki.${hostName}.aclUse must be true when usersFile is not null";
+    }
+    {
+      assertion = cfg.aclUse -> cfg.usersFile != null;
+      message = "services.dokuwiki.${hostName}.usersFile must be set if aclUse is true";
     }]) eachSite);
 
     services.phpfpm.pools = mapAttrs' (hostName: cfg: (
