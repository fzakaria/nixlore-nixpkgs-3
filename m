From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Uncommented accidentally comment
Date: Sun, 21 May 2017 11:01:27 +0000
Message-ID: <25960.patch.c0ee81fcd25c@nixpkgs.nixlore.dev>
In-Reply-To: <25960@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960/commits/c0ee81fcd25c0391cd129e4b33c3ca47104b9cf7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 355e0fff8d00..f63e23e32e27 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -46,7 +46,7 @@ in
         serviceConfig = {
           ExecStart = "${pkgs.znapzend}/bin/znapzend --logto=${cfg.logTo} --loglevel=${cfg.logLevel} ${optionalString cfg.noDestroy "--nodestroy"}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-          #Restart = "on-failure";
+          Restart = "on-failure";
         };
       };
     };
