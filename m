From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] znapzend service: Correct default for noDestroy
Date: Sun, 21 May 2017 11:01:29 +0000
Message-ID: <25960.patch.d6fc8b729b5e@nixpkgs.nixlore.dev>
In-Reply-To: <25960@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960/commits/d6fc8b729b5eea56b8c07180a6693704cfe681ab
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index b69209ba69b8..8c5af80c8fb7 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -26,7 +26,7 @@ in
 
       noDestroy = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = "Does all changes to the filesystem except destroy";
       };
     };
