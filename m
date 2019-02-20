From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: Fix syntax error in config.php DB_PASS field
Date: Wed, 20 Feb 2019 00:24:51 +0000
Message-ID: <56076.patch.7ae4b4897aeb@nixpkgs.nixlore.dev>
In-Reply-To: <56076@nixpkgs.nixlore.dev>
References: <56076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56076/commits/7ae4b4897aeb90681bbc3a70696433c3cd3f07c0
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty password case would write `define('DB_PASS', )` instead of `define('DB_PASS', '')`.
---
 nixos/modules/services/web-apps/tt-rss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index fa42ce812342..f7a3daa5fdd5 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -40,7 +40,7 @@ let
         else if (cfg.database.passwordFile != null) then
           "file_get_contents('${cfg.database.passwordFile}')"
         else
-          ""
+          "''"
       });
       define('DB_PORT', '${toString dbPort}');
 
