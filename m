From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 1.4.0 -> 1.4.1
Date: Sat, 19 Dec 2026 05:19:05 +0000
Message-ID: <604522.patch.6023cebdaf6e@nixpkgs.nixlore.dev>
In-Reply-To: <604522@nixpkgs.nixlore.dev>
References: <604522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604522/commits/6023cebdaf6e6247752b7f93a6691cffe6524750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tikz-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index 3b1e3a73f4de..eb691d2fd0da 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "1.4.0";
+  version = "1.4.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -25,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-uvTSzSTgWqlMHsVGA+tFMqVGeqgk8+YT34yGIGq2iRk=";
+    hash = "sha256-Zm/gqaIEUg8EGRSE/VKrrCpu4bpTAFqSTKOx9pgfW60=";
   };
 
   cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-YkYJPo9FpKhGxBsRiuCnqFqllI3f03Dc17IKCNWPPls=";
+  cargoHash = "sha256-jpoEKFdOxPDY+TJ7ljkMTCsvVN+YOQPEDyRKRt3+CqQ=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-Y/qwlBcPMzFesLHZIg455pGVqJBxoImxRYXfJzkaukc=";
+    hash = "sha256-Akwf2voVG8rKeMjHtsZQv3FxFLl2vMjASlzt5WkmU5c=";
   };
 
   preBuild = ''
