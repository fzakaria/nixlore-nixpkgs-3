From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grocy: 4.7.1 -> 4.8.0
Date: Sun, 20 Dec 2026 02:48:52 +0000
Message-ID: <604916.patch.40b822923e80@nixpkgs.nixlore.dev>
In-Reply-To: <604916@nixpkgs.nixlore.dev>
References: <604916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604916/commits/40b822923e80049c3e4404e85c5074f84366ac73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbcab15d9da84845513686bd80006505a5de557b)
---
 pkgs/by-name/gr/grocy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index 7f755a323f0a..1e3fcbb599d4 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -12,22 +12,22 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "grocy";
-  version = "4.7.1";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "grocy";
     repo = "grocy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WhGXMQfc8yHc2B8YBuoVhGjj33Uj8NOdM1hG48bPBrg=";
+    hash = "sha256-3q9jRmN9ORfZfPfApMbHjb0xucyyPI5mt5zO1ZcLx8k=";
   };
 
   # Upstream composer.json file is missing the name, description and license fields
   composerStrictValidation = false;
-  vendorHash = "sha256-mxZcRga2mUyZPyvy77H5INF8tDr/UEj4hw+DhIL9o6M=";
+  vendorHash = "sha256-/mTj5GO2qn/QZCpbdV8b1Mm2rYx0fQ4j9ulE8jz5KKI=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-NnAhw53Ojh0VGWOkwlOoN8mm7/BOUutgV87/Z14dfxg=";
+    hash = "sha256-fVCA8rHXLExT1MRbm7UNg67E0ocEglEfpRwjZT0+4/I=";
   };
 
   nativeBuildInputs = [
