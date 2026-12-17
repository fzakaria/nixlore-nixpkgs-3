From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyyaml: use finalAttrs
Date: Thu, 17 Dec 2026 22:10:32 +0000
Message-ID: <603964.patch.a197ef4bace3@nixpkgs.nixlore.dev>
In-Reply-To: <603964@nixpkgs.nixlore.dev>
References: <603964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603964/commits/a197ef4bace35400c97655ded08f6478b00f2947
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0a05fd3591d8677ff265259835dff6a4a3b3854)
---
 pkgs/development/python-modules/pyyaml/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index a10d391de788..3334bc0db9a5 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyyaml";
   version = "6.0.5";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "pyyaml";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-HOc6K4EXLW+v8pStka4y8s5XcLX1YdzRzgYbfg4Z92M=";
   };
 
@@ -32,10 +32,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    changelog = "https://github.com/yaml/pyyaml/blob/${src.rev}/CHANGES";
+    changelog = "https://github.com/yaml/pyyaml/blob/${finalAttrs.src.tag}/CHANGES";
     description = "Next generation YAML parser and emitter for Python";
     homepage = "https://github.com/yaml/pyyaml";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
