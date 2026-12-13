From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/rayfish: inherit package maintainers
Date: Sun, 13 Dec 2026 11:38:18 +0000
Message-ID: <601808.patch.7b71e793924f@nixpkgs.nixlore.dev>
In-Reply-To: <601808@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808/commits/7b71e793924fa0e3bc920599c83c45e4112b955b
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rayfish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/rayfish.nix b/nixos/modules/services/networking/rayfish.nix
index 628a5ae2b855..7cdd3d0d2c71 100644
--- a/nixos/modules/services/networking/rayfish.nix
+++ b/nixos/modules/services/networking/rayfish.nix
@@ -67,5 +67,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ malix ];
+  meta.maintainers = pkgs.rayfish.meta.maintainers ++ [ lib.maintainers.malix ];
 }
