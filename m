From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/80] Fix swap in runit
Date: Thu, 23 May 2019 20:55:10 +0000
Message-ID: <61972.patch.9321d617d505@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/9321d617d505553eba6a955e044ed6a00c19106b
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index 7a36eb70d6c0..09b08cebbee1 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -59,7 +59,7 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
           done
 
           # Swap script
-          ${map mkSwapScript config.swapDevices}
+          ${lib.concatStringsSep "\n\n" (map mkSwapScript config.swapDevices)}
 
           exec runsvdir -P /run/current-services/
         '';
