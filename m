From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grocy: 4.8.0 -> 4.8.1
Date: Sun, 20 Dec 2026 22:36:43 +0000
Message-ID: <605244.patch.c68117453fcd@nixpkgs.nixlore.dev>
In-Reply-To: <605244@nixpkgs.nixlore.dev>
References: <605244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605244/commits/c68117453fcde0b23c0f6d29386cc83e36a80689
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grocy/grocy/releases/tag/v4.8.1

(cherry picked from commit 3501cde5217c0ead128b6300113d05d7bf7290dd)
---
 pkgs/by-name/gr/grocy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index 1e3fcbb599d4..05de84bc7ec8 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -12,18 +12,18 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "grocy";
-  version = "4.8.0";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "grocy";
     repo = "grocy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3q9jRmN9ORfZfPfApMbHjb0xucyyPI5mt5zO1ZcLx8k=";
+    hash = "sha256-ngUw6GwyrxRbBQWlvfgSfoMnvgUvNR/1T1aMPCCOYp8=";
   };
 
   # Upstream composer.json file is missing the name, description and license fields
   composerStrictValidation = false;
-  vendorHash = "sha256-/mTj5GO2qn/QZCpbdV8b1Mm2rYx0fQ4j9ulE8jz5KKI=";
+  vendorHash = "sha256-AiVNHgeA5ThHgUcHQ3W43/86HqQQS8G/o+CtMCkbb5g=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
