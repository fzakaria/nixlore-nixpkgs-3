From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] websurfx: 1.29.9 -> 1.31.1
Date: Sat, 26 Dec 2026 10:38:23 +0000
Message-ID: <607589.patch.d7a6d66b3307@nixpkgs.nixlore.dev>
In-Reply-To: <607589@nixpkgs.nixlore.dev>
References: <607589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607589/commits/d7a6d66b33070f3e798f72ef895f9b1b0227233c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/we/websurfx/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
index 3377952a6014..7c4bd2909d0e 100644
--- a/pkgs/by-name/we/websurfx/package.nix
+++ b/pkgs/by-name/we/websurfx/package.nix
@@ -1,26 +1,32 @@
 {
   lib,
+  aws-lc,
+  cacert,
   fetchFromGitHub,
   rustPlatform,
-  openssl,
   pkg-config,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "websurfx";
-  version = "1.29.9";
+  version = "1.31.1";
 
   src = fetchFromGitHub {
     owner = "neon-mmd";
     repo = "websurfx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qSgNyK9W38wAkL0EM9HIFJOilPNQWeHRNpiasGbBL0I=";
+    hash = "sha256-GymR5fTxSn4JYnvgZ2lvZHsrH8dXSn9tl0bP1wwC8fY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+  ];
 
-  cargoHash = "sha256-oI9+nMDkmRLxN0dw/X1zchsSUrr5ZC4qQgXoBKR0AbU=";
+  nativeCheckInputs = [ cacert ];
+
+  cargoHash = "sha256-v/5DYVTZXWsioSsAEgJlp6dVurnYUSO7kbuOVy+52u4=";
 
   postPatch = ''
     substituteInPlace src/handler.rs \
@@ -36,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r public $out/opt/websurfx
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source alternative to searx";
     longDescription = ''
