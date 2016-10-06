From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php-fpm: add reload support
Date: Thu, 06 Oct 2016 03:02:18 +0000
Message-ID: <19281.patch.47a8f1ea85ec@nixpkgs.nixlore.dev>
In-Reply-To: <19281@nixpkgs.nixlore.dev>
References: <19281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19281/commits/47a8f1ea85ec461ddb0d3d2e9eddd51f34bf070a
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends sending USR2 for a graceful reload.
---
 nixos/modules/services/web-servers/phpfpm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 787eed1c0ca4..ed537e7122a2 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -128,8 +128,8 @@ in {
       serviceConfig = {
         Type = "notify";
         ExecStart = "${cfg.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${phpIni}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
       };
     };
-
   };
 }
