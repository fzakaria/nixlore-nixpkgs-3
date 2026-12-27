From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelican-panel: 1.0.0 -> 1.0.1
Date: Sun, 27 Dec 2026 08:21:07 +0000
Message-ID: <607955.patch.c2c24439ab73@nixpkgs.nixlore.dev>
In-Reply-To: <607955@nixpkgs.nixlore.dev>
References: <607955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607955/commits/c2c24439ab73df8bb9c66a67cd885bfc15b636df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-panel/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index 21329aa9d4c3..5a2e8dac29d1 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -11,13 +11,13 @@
 }:
 php85.buildComposerProject2 (finalAttrs: {
   pname = "pelican-panel";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7NXqwQ1LDf5LCrmewV2y5+yFSQTtolH9O80SKqmTtF0=";
+    hash = "sha256-U9Iw+bGKzlOeZsDqe+qjfBGT0i5F2tV+ujZhoBKT/28=";
   };
 
   nativeBuildInputs = [
@@ -25,14 +25,14 @@ php85.buildComposerProject2 (finalAttrs: {
     yarnConfigHook
   ];
 
-  vendorHash = "sha256-GfAHR3M7ufotPL3JKa2GNiiSqt6JvY6ly2HnWwWqor0=";
+  vendorHash = "sha256-WYfvq6cDF8cI7WyrMppNxTSy4JtGLpgnDExvhbjQbjs=";
 
   # Disable plugin page until support is added in NixOS module
   patches = lib.optional (!enablePlugins) ./disable-plugin-page.patch;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-y5f9zHFAtM+b//FN/soQN0adrBmDeIldK2ueub4zDf8=";
+    hash = "sha256-KpFf6OvebtZg7dMNzbGuaRvLFFXwcC+yMtAiwXP1hjM=";
   };
 
   installPhase = ''
