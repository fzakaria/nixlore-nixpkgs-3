From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.markitdown: 0.1.8 -> 0.1.10
Date: Fri, 01 Jan 2027 22:22:59 +0000
Message-ID: <610323.patch.2c801d31bd98@nixpkgs.nixlore.dev>
In-Reply-To: <610323@nixpkgs.nixlore.dev>
References: <610323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610323/commits/2c801d31bd98244b7cdb18ea8a043dd56ebb6c48
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/markitdown/compare/v0.1.8...v0.1.10

Changelog: https://github.com/microsoft/markitdown/releases/tag/v0.1.10
---
 .../python-modules/markitdown/default.nix     | 52 +++++++++++++------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index e5855eaa835b..584edc8202e6 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -4,6 +4,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # patches
+  fetchpatch,
+
   # build-system
   hatchling,
 
@@ -11,6 +14,7 @@
   azure-ai-documentintelligence,
   azure-identity,
   beautifulsoup4,
+  certifi,
   charset-normalizer,
   defusedxml,
   lxml,
@@ -31,6 +35,7 @@
 
   # tests
   pytestCheckHook,
+  pyyaml,
 
   # passthru
   gitUpdater,
@@ -41,26 +46,33 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "markitdown";
-  version = "0.1.8";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "markitdown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nOzhvIqyq5iV2pKeHqStKELFLRnTRF7+pbxHaV0XZ4s=";
+    hash = "sha256-I+9fj//PIqXYRJhSyu0nmeV4K8N2nQl1idgtUDmFXvY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/markitdown";
 
-  build-system = [ hatchling ];
-
-  pythonRelaxDeps = [
-    "magika"
-    "mammoth"
-    "youtube-transcript-api"
+  # Strip the monorepo path down to this package's source root.
+  patchFlags = [ "-p3" ];
+
+  patches = [
+    # DOCX XXE hardening and a flaky PDF test fix:
+    # https://github.com/microsoft/markitdown/pull/3056
+    (fetchpatch {
+      name = "defusedxml-xxe-and-flaky-pdf-test.patch";
+      url = "https://github.com/microsoft/markitdown/commit/3ad018d01cdd2227f8e0942c18b199df547503b5.patch";
+      hash = "sha256-z1a52laHug429Ro/bhGut44JJ4ywK0cu5KLuPgZUc04=";
+    })
   ];
 
+  build-system = [ hatchling ];
+
   optional-dependencies = {
     all = [
       python-pptx
@@ -109,6 +121,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     beautifulsoup4
+    certifi
     requests
     markdownify
     magika
@@ -123,19 +136,26 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = lib.optionals isNotAarch64Linux [ "markitdown" ];
   doCheck = isNotAarch64Linux;
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.all;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.all;
+
+  disabledTestPaths = [
+    # Requires optional azure-ai-contentunderstanding, unavailable in nixpkgs.
+    "tests/test_cu.py"
+  ];
 
   disabledTests = [
-    # Require network access
+    # Require network access (without skipping the mocked HTTPS speech test)
+    "test_convert_http_uri"
+    "test_convert_url"
     "test_markitdown_remote"
-    "test_module_vectors"
-    "test_cli_vectors"
-    "test_module_misc"
+    "test_speech_transcription and not test_speech_transcription_uses_https"
 
     # Require optional azure-ai-contentunderstanding, unavailable in nixpkgs.
-    # The fallback stubs hit `UserAgentPolicy() takes no arguments`.
-    "test_nonexistent_analyzer_raises_value_error"
-    "test_cu_registered_before_docintel"
+    "test_cu_file_types"
   ];
 
   passthru.updateScript = gitUpdater {
