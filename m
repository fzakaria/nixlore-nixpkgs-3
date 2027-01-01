From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jiter: 0.18.0 -> 0.21.0
Date: Fri, 01 Jan 2027 15:58:44 +0000
Message-ID: <610201.patch.cd840994e819@nixpkgs.nixlore.dev>
In-Reply-To: <610201@nixpkgs.nixlore.dev>
References: <610201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610201/commits/cd840994e8198746c3d02a26af28e328f9c7ee9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pydantic/jiter/releases/tag/v0.21.0
---
 pkgs/development/python-modules/jiter/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jiter/default.nix b/pkgs/development/python-modules/jiter/default.nix
index 72c3f301ba3a..456407d0ffb8 100644
--- a/pkgs/development/python-modules/jiter/default.nix
+++ b/pkgs/development/python-modules/jiter/default.nix
@@ -11,21 +11,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jiter";
-  version = "0.18.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "jiter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FhDiGOVgEQ/Y9emj1xWVHIHC5Ueqkh9FcQD/Pv89z/M=";
+    hash = "sha256-Lm3X43NLaPn6yCEUg9UDxCyNyNUdpGVZipiHIKcHDPs=";
   };
 
-  postPatch = ''
-    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
-  '';
-
-  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-bGQXQRkeTbf/RMbXNoqOp0IL/iLAah/CPHiOwXjA8QM=";
+  };
 
   buildAndTestSubdir = "crates/jiter-python";
 
@@ -47,7 +46,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Fast iterable JSON parser";
     homepage = "https://github.com/pydantic/jiter/";
-    changelog = "https://github.com/pydantic/jiter/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/pydantic/jiter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
