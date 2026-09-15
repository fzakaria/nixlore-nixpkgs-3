From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.openapi-pydantic: 0.5.1 -> 0.6.0
Date: Tue, 15 Sep 2026 07:14:55 +0000
Message-ID: <563493.patch.94412c96d0c6@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/94412c96d0c69bc6324db81b11d91722d518aada
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071455.uQAU3CVfDt-y-HrpxnP53lQ3PhmkQ4G8Zuy1CtQhPDk@z>

Diff: https://github.com/mike-oakley/openapi-pydantic/compare/v0.5.1...v0.6.0
Changelog: https://github.com/mike-oakley/openapi-pydantic/releases/tag/v0.6.0
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 .../openapi-pydantic/default.nix              | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-pydantic/default.nix b/pkgs/development/python-modules/openapi-pydantic/default.nix
index da4053638982..37a8f54f4136 100644
--- a/pkgs/development/python-modules/openapi-pydantic/default.nix
+++ b/pkgs/development/python-modules/openapi-pydantic/default.nix
@@ -2,24 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   pydantic,
+
+  # tests
+  openapi-spec-validator,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openapi-pydantic";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mike-oakley";
     repo = "openapi-pydantic";
-    rev = "v${version}";
-    hash = "sha256-SMAjzHGuu+QVWe/y8jQ4UWJI9f+pLR2BxgjvE6vOT0Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8vjZ2Sy5LY3h5PacLyUIga/xorGM27WmWxAHI6i7wUs=";
   };
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   dependencies = [
@@ -30,10 +38,16 @@ buildPythonPackage rec {
     "openapi_pydantic"
   ];
 
+  nativeCheckInputs = [
+    openapi-spec-validator
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Pydantic OpenAPI schema implementation";
     homepage = "https://github.com/mike-oakley/openapi-pydantic";
+    changelog = "https://github.com/mike-oakley/openapi-pydantic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ taha-yassine ];
   };
-}
+})
