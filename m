From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redisinsight: add update script
Date: Sun, 27 Dec 2026 05:02:57 +0000
Message-ID: <607922.patch.c43abeccc6bd@nixpkgs.nixlore.dev>
In-Reply-To: <607922@nixpkgs.nixlore.dev>
References: <607922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607922/commits/c43abeccc6bd850aa0bfdb68d7c4572616b4d1fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5605c814294a34ba206c25b383c41a4e8e60c3bd)
---
 pkgs/by-name/re/redisinsight/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index fb26d8c38ead..d00b4756c383 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   makeDesktopItem,
+  nix-update-script,
 
   copyDesktopItems,
   dart-sass,
@@ -172,6 +173,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "baseOfflineCache"
+      "--custom-dep"
+      "innerOfflineCache"
+      "--custom-dep"
+      "apiOfflineCache"
+    ];
+  };
+
   meta = {
     description = "Developer GUI for Redis";
     downloadPage = "https://github.com/redis/RedisInsight";
