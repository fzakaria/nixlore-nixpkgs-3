From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestion from @yzhou216
Date: Thu, 24 Sep 2026 10:32:39 +0000
Message-ID: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
In-Reply-To: <566470@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470/commits/c2f4f8000b352ba68bb8ea2c4ffed89a0b489a9f
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 nixos/modules/services/web-apps/t3code.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
index 9c15835045fc..4a714f74be3c 100644
--- a/nixos/modules/services/web-apps/t3code.nix
+++ b/nixos/modules/services/web-apps/t3code.nix
@@ -81,7 +81,7 @@ in
     users.users.${cfg.user} = lib.mkMerge [
       {
         linger = true;
-        packages = [ cfg.package ];
+        packages = [ cfg.package ] ++ cfg.package.runtimePackages or [ ];
       }
       (lib.mkIf (cfg.user == "t3code") {
         isNormalUser = true;
