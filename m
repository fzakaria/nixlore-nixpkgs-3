From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelfmark: 1.8.0 -> 1.9.1; fix update script
Date: Fri, 01 Jan 2027 00:30:19 +0000
Message-ID: <609993.patch.f514328df1a2@nixpkgs.nixlore.dev>
In-Reply-To: <609993@nixpkgs.nixlore.dev>
References: <609993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609993/commits/f514328df1a2081710b68c187bfbe1e1969d1c4c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 5e083ec839f3..4f6a930fecaa 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -42,13 +42,13 @@ let
     socksio
   ];
 
-  version = "1.8.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-4rgWaW1XKYvFw/UGEZEmFHUbr4Pcin/G2i4hdCLBplU=";
+    hash = "sha256-igIsOlDLcJ5jlfgDFIYYGjg2z7xMJ0erxW9T3P+W1/M=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
@@ -57,7 +57,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-    npmDepsHash = "sha256-ngaPaEANDi9gRKkadGkgwWkAhJMN537RD5XhXQkRl48=";
+    npmDepsHash = "sha256-fnb/mIhhlS5ZGMQC9etE6jiNEOSIIy5RPXiroLR+4dw=";
 
     installPhase = ''
       runHook preInstall
@@ -111,15 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (nixosTests) shelfmark;
     };
 
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (nix-update-script {
-        extraArgs = [
-          "--subpackage=frontend"
-          "--version=skip"
-        ];
-      })
-    ];
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
