From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluux-messenger: 0.19.1 -> 0.19.3
Date: Sun, 27 Dec 2026 07:44:45 +0000
Message-ID: <607946.patch.c1a7d76d9766@nixpkgs.nixlore.dev>
In-Reply-To: <607946@nixpkgs.nixlore.dev>
References: <607946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607946/commits/c1a7d76d97661e86c96b05ad25bb9c2623554dde
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluux-messenger/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index 23626d97347a..64635cea4276 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluux-messenger";
-  version = "0.19.1";
+  version = "0.19.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -29,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "processone";
     repo = "fluux-messenger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zGAIeGSgk+5mAN7vFx3SQoFF/6/OGBRZ7SMpnUSSc3s=";
+    hash = "sha256-canZ72RnZl2+kRHQANH/roG97j88cfn4ySjnelcp+1o=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-AhrmOrP83ml978aIvqjPj8GWVj68Pvj+3gubk/WD/Y4=";
+    hash = "sha256-tAatj3kAuHq+QknT+LUmMxiTLRLUdEtnyIL6i7yhsjM=";
   };
 
   cargoRoot = "apps/fluux/src-tauri";
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
-  cargoHash = "sha256-w4VY8Bt9Ln3a3+v5ALWE/34KxsTEGujijlyKRfs9gcc=";
+  cargoHash = "sha256-kwYQmpFfGz0qAIEwHuGWcodLL0mFRiY1aFP3k9ET29c=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
