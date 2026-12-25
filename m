From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] python3Packages.trl: 1.18.2 -> 1.20.0
Date: Fri, 25 Dec 2026 17:39:15 +0000
Message-ID: <607317.patch.40b0938e0e8e@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/40b0938e0e8ee71087c699f40c2b64868861d844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173915.kLuohwDsaZWzjbHx9ctYhksTyT7Eay8BnIfcJ_Z1ljo@z>

Diff: https://github.com/huggingface/trl/compare/v1.18.2...v1.20.0

Changelog: https://github.com/huggingface/trl/releases/tag/v1.20.0

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/trl/default.nix            | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
index 31f8ce4769a3..428c6fc8b8d6 100644
--- a/pkgs/development/python-modules/trl/default.nix
+++ b/pkgs/development/python-modules/trl/default.nix
@@ -9,21 +9,28 @@
   # dependencies
   accelerate,
   datasets,
+  huggingface-hub,
+  jinja2,
+  numpy,
   packaging,
-  rich,
+  pandas,
+  psutil,
+  pyarrow,
+  pyyaml,
+  torch,
   transformers,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "trl";
-  version = "1.18.2";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "trl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRABwKwCyy4C7NrkpYu5qPlz5aRmSc/wGq3AFtO6w34=";
+    hash = "sha256-3az5mKsRZxMfD67WuPJwGg+Y6z7i+3Am77kyya41N0U=";
   };
 
   build-system = [ setuptools ];
@@ -31,8 +38,15 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     accelerate
     datasets
+    huggingface-hub
+    jinja2
+    numpy
     packaging
-    rich
+    pandas
+    psutil
+    pyarrow
+    pyyaml
+    torch
     transformers
   ];
 
