From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] np2kai: fix mainProgram
Date: Sat, 19 Dec 2026 22:50:26 +0000
Message-ID: <604835.patch.8adea9e96e5c@nixpkgs.nixlore.dev>
In-Reply-To: <604835@nixpkgs.nixlore.dev>
References: <604835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604835/commits/8adea9e96e5c60dddb87322467b455cad63216eb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: mainProgram is already correct on master
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/np/np2kai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index e1f2a7a3ff7f..ab157305fa41 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     # This is a fork from the original np2, which lacked any licensing information for most of its code -> Unfree
     license = lib.licenses.unfree;
     maintainers = [ ];
-    mainProgram = "${if enableX11 then "x" else "sdl"}np21kai";
+    mainProgram = "${if enableX11 then "x" else "sdl"}np21kai_sdl2";
     platforms = lib.platforms.x86;
   };
 })
