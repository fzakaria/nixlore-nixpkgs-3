From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] essh: 0.4.1 -> 0.4.2
Date: Sat, 02 Jan 2027 14:10:55 +0000
Message-ID: <610635.patch.dc219da8c532@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/dc219da8c5325908b09e2a0645565761894845ad
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matthart1983/essh/releases/tag/v0.4.2
---
 pkgs/by-name/es/essh/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/es/essh/package.nix b/pkgs/by-name/es/essh/package.nix
index 208719da1055..5a6c6fa5f878 100644
--- a/pkgs/by-name/es/essh/package.nix
+++ b/pkgs/by-name/es/essh/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  aws-lc,
   fetchFromGitHub,
   pkg-config,
   rustPlatform,
@@ -10,22 +11,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "essh";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "essh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-amv4//HWf928oKHiZEdhJo4EzeFDCDXSz2fy7PT0CIs=";
+    hash = "sha256-HuHnjMhRFZ4Ef7ADaDVtO5hvjsPLAK6zU7ODA9+UrJ4=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-DWWzQ4T2FiOy8JzepAgsV0fr73RMSaNuoCDp55vaaJo=";
+  cargoHash = "sha256-qFlROzE3K55Sb0y1ceZQ6mpn1YnreN06pVoJCi4bi9w=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   nativeCheckInputs = [ versionCheckHook ];
 
