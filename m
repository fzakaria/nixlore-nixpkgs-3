From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.cpdf:_2.9.3_=E2=86=92_2.9.4?=
Date: Mon, 21 Dec 2026 07:47:53 +0000
Message-ID: <605374.patch.027e55ac3029@nixpkgs.nixlore.dev>
In-Reply-To: <605374@nixpkgs.nixlore.dev>
References: <605374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605374/commits/027e55ac3029fd1cd24b9f29f0fb22059a3f0952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c5688a1dd95aa69868c8ad83d4a360100fbd381)
---
 pkgs/development/ocaml-modules/cpdf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cpdf/default.nix b/pkgs/development/ocaml-modules/cpdf/default.nix
index de3492876396..b523517e7c8c 100644
--- a/pkgs/development/ocaml-modules/cpdf/default.nix
+++ b/pkgs/development/ocaml-modules/cpdf/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-cpdf";
-  version = "2.9.3";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "johnwhitington";
     repo = "cpdf-source";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rMpg0JJa9IEK1IeCo1Gyq/479On5YvaheCxZHvcTuwY=";
+    hash = "sha256-VKwZbU/mddUYQJuOshn103wZ/frhRg8BnewccDHZ+y4=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "PDF Command Line Tools";
     homepage = "https://www.coherentpdf.com/";
-    changelog = "https://github.com/johnwhitington/cpdf-source/blob/${finalAttrs.src.rev}/Changes.txt";
+    changelog = "https://github.com/johnwhitington/cpdf-source/blob/${finalAttrs.src.rev}/CHANGES.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ vbgl ];
     teams = with lib.teams; [ ngi ];
