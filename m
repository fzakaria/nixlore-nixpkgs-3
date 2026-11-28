From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-assistant-arknights: modernize
Date: Sat, 28 Nov 2026 21:11:38 +0000
Message-ID: <594719.patch.11f684caf60e@nixpkgs.nixlore.dev>
In-Reply-To: <594719@nixpkgs.nixlore.dev>
References: <594719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594719/commits/11f684caf60ef309dbdd7c5f8af7d3fca56890f8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix | 3 +++
 pkgs/by-name/ma/maa-assistant-arknights/package.nix         | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 0a8178cba45b..6180b4e35bac 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -18,6 +18,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "fastdeploy-ppocr";
   version = "0-unstable-2026-09-18";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MaaXYZ";
     repo = "FastDeploy";
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index 0deee524ef8d..856e0d45f4ba 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -29,10 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "maa-assistant-arknights";
   version = source.version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "MaaAssistantArknights";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = source.hash;
   };
 
@@ -103,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Arknights assistant";
     homepage = "https://github.com/MaaAssistantArknights/MaaAssistantArknights";
+    changelog = "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       Cryolitia
