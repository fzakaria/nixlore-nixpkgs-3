From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pawn-appetit: 0.12.1 -> 0.13.1
Date: Tue, 22 Dec 2026 10:52:06 +0000
Message-ID: <605943.patch.dda8e0940720@nixpkgs.nixlore.dev>
In-Reply-To: <605943@nixpkgs.nixlore.dev>
References: <605943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605943/commits/dda8e0940720bad85d6bf44f1209a81f7ee59329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pawn-appetit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pawn-appetit/package.nix b/pkgs/by-name/pa/pawn-appetit/package.nix
index 8643fdd4e4a3..173da2caec07 100644
--- a/pkgs/by-name/pa/pawn-appetit/package.nix
+++ b/pkgs/by-name/pa/pawn-appetit/package.nix
@@ -28,13 +28,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pawn-appetit";
-  version = "0.12.1";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "Pawn-Appetit";
     repo = "pawn-appetit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3kpExWdZh4Y0ZwBttpqE/nALyUJNWSEOy8HLcfauReY=";
+    hash = "sha256-tUekWT0+dtc3nuUkmG8k+OID0qD7uv3P+I5SsqhE1Vs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-c4ckvmzosWrB5eXG/xpOH8mYgNNMgqBZ9q8yU7Pjve4=";
+    hash = "sha256-dxRjzfD2EREjo2OVJGDMxlNbSWQhk2Y2RijKDdHNaYo=";
   };
 
   postPatch = ''
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
 
-  cargoHash = "sha256-b+v16vF5Puyp23r32Y1HtOvkboA2R2HRs1ktyDBQd84=";
+  cargoHash = "sha256-sKnng+ZNbSnjj0VgoEe69kxTG97UXqkHLLmy0OEjt1s=";
 
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
