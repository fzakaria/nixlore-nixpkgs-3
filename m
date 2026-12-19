From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] wordwarvi: fix meta and updateScript
Date: Sat, 19 Dec 2026 09:39:07 +0000
Message-ID: <604580.patch.7dbe9c2cafe0@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/7dbe9c2cafe04eae4625a5290078f0dd812df03d
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wo/wordwarvi/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wordwarvi/package.nix b/pkgs/by-name/wo/wordwarvi/package.nix
index 760299f0343c..bf7d63a3fdc5 100644
--- a/pkgs/by-name/wo/wordwarvi/package.nix
+++ b/pkgs/by-name/wo/wordwarvi/package.nix
@@ -53,7 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+    extraArgs = [
+      "--version=branch"
+      # base the version on release tags (v1.0.4), not other tags
+      "--version-regex=v(.*)"
+    ];
   };
 
   meta = {
@@ -69,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
         cc-by-30
         cc-by-sa-30
       ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "wordwarvi";
   };
-  platforms = lib.platforms.linux;
-  mainProgram = "wordwarvi";
 })
