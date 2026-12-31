From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazingjj: 0.8.0 -> 0.9.0
Date: Thu, 31 Dec 2026 01:34:27 +0000
Message-ID: <609671.patch.69c39040b542@nixpkgs.nixlore.dev>
In-Reply-To: <609671@nixpkgs.nixlore.dev>
References: <609671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609671/commits/69c39040b542b3ebde24d1b476383324dbac63b9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blazingjj/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blazingjj/package.nix b/pkgs/by-name/bl/blazingjj/package.nix
index a8668045d26e..86f920227c7f 100644
--- a/pkgs/by-name/bl/blazingjj/package.nix
+++ b/pkgs/by-name/bl/blazingjj/package.nix
@@ -4,25 +4,27 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   jujutsu,
+  gitMinimal,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "blazingjj";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "blazingjj";
     repo = "blazingjj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vefD93gzT6WEplpnYiENtzXLSeXBo+9K3/RYpSBafDs=";
+    hash = "sha256-dF+X83waJz8KqhPMwoocVqhBshd/tEgBvXmgxqySAVc=";
   };
 
-  cargoHash = "sha256-E/xddxdvCDWH1xPn/CPXFyJIHg1Dy6EG3VZMZouWHQY=";
+  cargoHash = "sha256-h0uiZZg0kj2HUqVa6wHeVhn6ZLxntroN3LDT1n31b38=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   nativeCheckInputs = [
     jujutsu
+    gitMinimal
   ];
 
   postInstall = ''
