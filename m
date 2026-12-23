From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/47] betteralign: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:26 +0000
Message-ID: <606552.patch.c3ddf426a1c7@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/c3ddf426a1c7e343bf6615e35c55871f44deeeb3
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betteralign/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
index a6308de7a94c..01062e147ed3 100644
--- a/pkgs/by-name/be/betteralign/package.nix
+++ b/pkgs/by-name/be/betteralign/package.nix
@@ -38,9 +38,9 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.Commit=$(cat COMMIT)"
-    ldflags+=" -X main.Date=$(cat SOURCE_DATE)"
-    ldflags+=" -X main.Timestamp=$(cat SOURCE_TIMESTAMP)"
+    ldflags+=("-X main.Commit=$(cat COMMIT)")
+    ldflags+=("-X main.Date=$(cat SOURCE_DATE)")
+    ldflags+=("-X main.Timestamp=$(cat SOURCE_TIMESTAMP)")
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -49,6 +49,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Make your Go programs use less memory (maybe)";
     longDescription = ''
