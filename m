From: "Jyun-Yan You" <jyyou.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pppd: fix build error
Date: Fri, 14 Feb 2020 05:16:51 +0000
Message-ID: <80090.patch.0f8d1ac47d9e@nixpkgs.nixlore.dev>
In-Reply-To: <80090@nixpkgs.nixlore.dev>
References: <80090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80090/commits/0f8d1ac47d9e64d4536c13fb9940d44a89fdb2ec
X-GitHub-Login: crabtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pppd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index b31bfa642358..c1cbdb461765 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -130,7 +130,7 @@ in
     systemdConfigs = listToAttrs (map mkSystemd enabledConfigs);
 
   in mkIf cfg.enable {
-    environment.etc = mkMerge etcFiles;
-    systemd.services = mkMerge systemdConfigs;
+    environment.etc = etcFiles;
+    systemd.services = systemdConfigs;
   };
 }
