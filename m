From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildVscode: skip absent Copilot SDK runtime
Date: Wed, 30 Dec 2026 20:44:36 +0000
Message-ID: <609569.patch.eb7f46a413e0@nixpkgs.nixlore.dev>
In-Reply-To: <609569@nixpkgs.nixlore.dev>
References: <609569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609569/commits/eb7f46a413e0767beeeed9c3d5f4a22fd4d98689
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes assumption that all vscode derivatives have the Copilot runtime
---
 pkgs/applications/editors/vscode/generic.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index dd4b4a9e5e1a..5a146e4ceac7 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -517,15 +517,21 @@ stdenv.mkDerivation (
       + (
         if lib.versionAtLeast vscodeVersion "1.148.0" then
           ''
-            patchelf \
-              --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
-              $out/lib/vscode/resources/app/node_modules.asar.unpacked/@microsoft/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+            copilot_sdk_runtime=$out/lib/${libraryName}/resources/app/node_modules.asar.unpacked/@microsoft/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+            if [ -e "$copilot_sdk_runtime" ]; then
+              patchelf \
+                --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
+                "$copilot_sdk_runtime"
+            fi
           ''
         else if lib.versionAtLeast vscodeVersion "1.146.0" then
           ''
-            patchelf \
-              --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
-              $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+            copilot_sdk_runtime=$out/lib/${libraryName}/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+            if [ -e "$copilot_sdk_runtime" ]; then
+              patchelf \
+                --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
+                "$copilot_sdk_runtime"
+            fi
           ''
         else
           ""
