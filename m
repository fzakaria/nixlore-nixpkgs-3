From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] changedetection-io: 0.70.4 -> 0.71.5
Date: Wed, 23 Dec 2026 22:13:08 +0000
Message-ID: <606669.patch.2d4694ddc822@nixpkgs.nixlore.dev>
In-Reply-To: <606669@nixpkgs.nixlore.dev>
References: <606669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669/commits/2d4694ddc82251cad9f6187a143b42b0d96ac5b8
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223221308.jf-HnU3IaPMgPZZkFB_uvLcQtOH1agY98rdvDV-SccM@z>

- Set `PYTHONPATH` in the wrapper. Since 0.71.4, templates with loops or filters such as `replace` are rendered in a new Python process, which could not find the dependencies.

Diff: https://github.com/dgtlmoon/changedetection.io/compare/0.70.4...0.71.5
Changelog: https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.5
Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../by-name/ch/changedetection-io/package.nix | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 4a9820b98737..a3a3d0784b32 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3Packages,
   nix-update-script,
@@ -9,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "changedetection-io";
-  version = "0.70.4";
+  version = "0.71.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
     tag = finalAttrs.version;
-    hash = "sha256-qz7fnFE2Hj7EAbX5pArkEvb1FDJg3g/U/DXNHXZKVjc=";
+    hash = "sha256-O4vwgOKyqC4womhueihzBTDrjod2it6Gzbb+lgD5UtY=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -26,6 +27,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRemoveDeps = [
     # Optional, upstream skips it when missing; not packaged
     "pyppeteerstealth"
+    # Optional skins, which depend on changedetection.io themselves; not packaged
+    "changedetection.io-skin-bookstyle"
+    "changedetection.io-skin-catppuccin"
     # Listed in requirements.txt so users can run the test suite
     "pytest"
     "pytest-flask"
@@ -45,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       brotli
       chardet
       cryptography
+      defusedxml
       diff-match-patch
       elementpath
       extruct
@@ -71,9 +76,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       loguru
       lxml
       mcp-types
+      meteorjson
       openapi-core
       openpyxl
-      orjson
       paho-mqtt
       panzi-json-logic
       # Not in requirements.txt, but the Playwright fetcher imports it
@@ -87,6 +92,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       python-engineio
       python-socketio
       pytz
+      pyyaml
       rank-bm25
       rapidfuzz
       referencing
@@ -104,6 +110,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ++ requests.optional-dependencies.socks
     ++ openapi-core.optional-dependencies.flask;
 
+  # Most templates are rendered by a new process of the unwrapped Python
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${placeholder "out"}/${python3Packages.python.sitePackages}:${python3Packages.makePythonPath finalAttrs.passthru.dependencies}"
+  ];
+
   nativeCheckInputs = [
     versionCheckHook
   ]
@@ -121,6 +135,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "changedetectionio/tests/llm"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Upstream only ignores unreachable link-local addresses on Linux
+    "test_junk_link_local_aaaa_record_does_not_block_a_public_site"
+    # Allocates 10 GB, which upstream only limits on Linux
+    "test_unknown_tokens_are_found_without_compiling_here"
+    # Darwin ignores TZDIR, and its own timezone database is not in the sandbox
+    "TestFormattableTimestampDaylightSaving"
+  ];
+
+  # The daylight saving tests set TZ, which needs a timezone database.
+  preCheck = ''
+    export TZDIR=${python3Packages.tzdata}/${python3Packages.python.sitePackages}/tzdata/zoneinfo
+  '';
+
   # The autouse live_server fixture binds a socket for every test.
   __darwinAllowLocalNetworking = true;
 
