From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1212.41233 -> 26.1215.22330
Date: Fri, 18 Dec 2026 19:51:35 +0000
Message-ID: <604371.patch.51c4dc9c60cd@nixpkgs.nixlore.dev>
In-Reply-To: <604371@nixpkgs.nixlore.dev>
References: <604371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604371/commits/51c4dc9c60cdc630fce3c6fb8d3729bb7ecfb932
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b20f370e0cbeeec58ada2805e9d8291a1b9b6701)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 pkgs/by-name/ch/chatgpt/update.sh   |  2 +-
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index e2028ce2c1be..4ea25a6b4467 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1212.41233",
+    "version": "26.1215.22330",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1212.41233.zip",
-      "hash": "sha256-4UiHeWhGHmcwDkl19BK7+cSPoYsBEKtXuqcS153Ss/E="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1215.22330.zip",
+      "hash": "sha256-cMzRb6IT4LCJplRv5KwenZ1UhW/LcKI5+3R/BXsxsfw="
     }
   },
   "aarch64-linux": {
-    "version": "26.1212.41233",
+    "version": "26.1215.22330",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1212.41233_arm64.deb",
-      "hash": "sha256-XCWtXo9k3n59UoBHM5UAAvKiohPnTauxXM4ch9P9RJI="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.22330_arm64.deb",
+      "hash": "sha256-KiFMTrSehNRYwtuEgn01WxpbKRJpjTIfKYKIxN5eOjU="
     },
     "primaryRuntime": {
-      "version": "26.1215.10338",
+      "version": "26.1216.11921",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1215.10338/codex-primary-runtime-linux-arm64-26.1215.10338.tar.xz",
-        "hash": "sha256-55QN2zaH9RweDmiojrj5HGPUv//bPitVviLnDr8H4ck="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1216.11921/codex-primary-runtime-linux-arm64-26.1216.11921.tar.xz",
+        "hash": "sha256-mD/Vh1jZoDkzENbz+FxkaloW+IYWmZBKOR+XdUJk1Xc="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1212.41233",
+    "version": "26.1215.22330",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1212.41233_amd64.deb",
-      "hash": "sha256-ByWUQwBvyx174Syd5pEobF6TBC9LS9gu3mrTsy6sj/4="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.22330_amd64.deb",
+      "hash": "sha256-aMnWBsykpelhtG+QFOJnUBK4+hPXPRV2HXGE2xJeFJo="
     },
     "primaryRuntime": {
-      "version": "26.1215.10338",
+      "version": "26.1216.11921",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1215.10338/codex-primary-runtime-linux-x64-26.1215.10338.tar.xz",
-        "hash": "sha256-Tw75zVKJzASVs6bEl1zGsxKonwlLAlDemxiL4mxD00Q="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1216.11921/codex-primary-runtime-linux-x64-26.1216.11921.tar.xz",
+        "hash": "sha256-T7nNJeUXJJ3bG9oSlNGOuW041/e7e2umUuZBrBDvrOA="
       }
     }
   }
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index b7bd64c7b26f..5269bad10b4b 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -81,7 +81,7 @@ while IFS= read -r asset; do
   (cd "$work/app" && asar extract-file "$asar_path" "${asset#/}")
 done < <(asar list "$asar_path" | grep -E '^/\.vite/build/[^/]+\.js$')
 statsig_key=$(single_line "Statsig client key" \
-  "$(grep -ohE 'sdkKey:"client-[A-Za-z0-9]+"' "$work/app/"*.js | cut -d '"' -f 2 | sort -u)")
+  "$(grep -ohE '"client-[A-Za-z0-9]{10,}"' "$work/app/"*.js | cut -d '"' -f 2 | sort -u)")
 
 # Only the Linux app bundle is patched to use a Nix-managed runtime.
 for entry in \
