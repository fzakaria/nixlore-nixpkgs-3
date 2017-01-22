From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio: remove autosave-interval from command-line options
Date: Sun, 22 Jan 2017 16:03:52 +0000
Message-ID: <22032.patch.d78f684656d7@nixpkgs.nixlore.dev>
In-Reply-To: <22032@nixpkgs.nixlore.dev>
References: <22032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22032/commits/d78f684656d74340f960084e8f6636cdfbca23f9
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 68ebcf35f6b0..e7f070d08773 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -203,7 +203,6 @@ in
           "--start-server=${mkSavePath cfg.saveName}"
           "--server-settings=${serverSettingsFile}"
           (optionalString (cfg.mods != []) "--mod-directory=${modDir}")
-          (optionalString (cfg.autosave-interval != null) "--autosave-interval ${toString cfg.autosave-interval}")
         ];
       };
     };
