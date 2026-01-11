From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] recomplauncher: support all Linux platforms
Date: Sun, 11 Jan 2026 05:18:49 +0000
Message-ID: <478929.patch.bd58b065a642@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/bd58b065a6427dbf3b2463a489fafee1c485f784
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recomplauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/recomplauncher/package.nix b/pkgs/by-name/re/recomplauncher/package.nix
index 13500f3abbe7..45deebfbfa8f 100644
--- a/pkgs/by-name/re/recomplauncher/package.nix
+++ b/pkgs/by-name/re/recomplauncher/package.nix
@@ -90,6 +90,6 @@ steam.buildRuntimeEnv {
   runScript = lib.getExe recomplauncher-unwrapped;
 
   meta = recomplauncher-unwrapped.meta // {
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 }
