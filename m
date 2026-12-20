From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] steam-play-none: support all Linux platforms
Date: Sun, 20 Dec 2026 20:18:32 +0000
Message-ID: <605185.patch.17e3016dda75@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/17e3016dda75b7ebd764a891feec3b8c2ae90939
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-play-none/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
index 040c6869b144..e5d72928b6c4 100644
--- a/pkgs/by-name/st/steam-play-none/package.nix
+++ b/pkgs/by-name/st/steam-play-none/package.nix
@@ -44,6 +44,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       matthewcroughan
       Scrumplex
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
