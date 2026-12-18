From: "jannickr2j1" <184571256+jannickr2j1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestion from @Jerryx0709
Date: Fri, 18 Dec 2026 19:21:36 +0000
Message-ID: <604361.patch.aa18fed6a5b1@nixpkgs.nixlore.dev>
In-Reply-To: <604361@nixpkgs.nixlore.dev>
References: <604361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604361/commits/aa18fed6a5b13537df8020a6ec60b99c4ac82199
X-GitHub-Login: jannickr2j1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jerryx77 <hujerryx77@gmail.com>
---
 pkgs/by-name/fr/fred-tv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fred-tv/package.nix b/pkgs/by-name/fr/fred-tv/package.nix
index 464c1f365a4e..8c6f301c013d 100644
--- a/pkgs/by-name/fr/fred-tv/package.nix
+++ b/pkgs/by-name/fr/fred-tv/package.nix
@@ -100,7 +100,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "IPTV client with M3U and Xtream Codes support";
     homepage = "https://github.com/Fredolx/open-tv";
     changelog = "https://github.com/Fredolx/open-tv/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
+    license = with lib.licenses; AND [
+      gpl2Only
+      asl20
+    ];
     mainProgram = "open_tv";
     maintainers = [ lib.maintainers.jannickr2j1 ];
     platforms = [ "x86_64-linux" ];
