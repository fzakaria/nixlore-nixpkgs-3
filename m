From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adrs: 0.13.1 -> 0.15.0
Date: Sat, 26 Dec 2026 01:33:05 +0000
Message-ID: <607468.patch.ce245b2a8bbf@nixpkgs.nixlore.dev>
In-Reply-To: <607468@nixpkgs.nixlore.dev>
References: <607468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607468/commits/ce245b2a8bbf1107c1f38f65b2c9d60b553dd313
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adrs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adrs/package.nix b/pkgs/by-name/ad/adrs/package.nix
index 457469f9fc90..5f60cd20121c 100644
--- a/pkgs/by-name/ad/adrs/package.nix
+++ b/pkgs/by-name/ad/adrs/package.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  gitMinimal,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adrs";
-  version = "0.13.1";
+  version = "0.15.0";
 
   __structuredAttrs = true;
 
@@ -17,15 +18,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "joshrotenberg";
     repo = "adrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KmmDFCuWH0lqsy6NauTUMU7V68eplkAGGrH8k2TxYgg=";
+    hash = "sha256-sxNPee+u7flYqNRHEOd0JNV7+UsEeZqofXiQch0ohx8=";
   };
 
-  cargoHash = "sha256-JeIA5ACi7i2E2JX8DuskhGax5jTd57rYH8pZ5UekVgc=";
+  cargoHash = "sha256-LaojQe+6hEidCuII7irhh8iiXn2dLGtz4p6PeMputyE=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ oniguruma ];
 
+  nativeCheckInputs = [ gitMinimal ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
