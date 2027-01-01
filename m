From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.fasttransform: 0.0.6 -> 0.0.8
Date: Fri, 01 Jan 2027 23:57:06 +0000
Message-ID: <610364.patch.a466c1014c3f@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/a466c1014c3ffd37c80c7b8e17d4d876141d9724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fasttransform/compare/0.0.6...0.0.8

Changelog: https://github.com/AnswerDotAI/fasttransform/releases/tag/0.0.8
---
 pkgs/development/python-modules/fasttransform/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransform/default.nix b/pkgs/development/python-modules/fasttransform/default.nix
index abbd84dc2531..0e4dcad722df 100644
--- a/pkgs/development/python-modules/fasttransform/default.nix
+++ b/pkgs/development/python-modules/fasttransform/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransform";
-  version = "0.0.6";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransform";
     tag = finalAttrs.version;
-    hash = "sha256-08DgFIBFRAwXSFiWeXmlDG8KeQ7xTqx9X++U8rlOvGs=";
+    hash = "sha256-NjZSCahuJAAqbYombKivar9HXlVIehlCGkohFpVd0jo=";
   };
 
   build-system = [ setuptools ];
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Main building block of data pipelines in fastai";
     homepage = "https://github.com/AnswerDotAI/fasttransform";
-    changelog = "https://github.com/AnswerDotAI/fasttransform/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/AnswerDotAI/fasttransform/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
