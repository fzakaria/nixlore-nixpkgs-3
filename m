From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] recomplauncher: support all Linux platforms
Date: Sun, 20 Dec 2026 20:18:30 +0000
Message-ID: <605185.patch.f5e14aeb1228@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/f5e14aeb12288ab560b559266a3e1295d255649c
X-GitHub-Login: keenanweaver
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
