From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glances: 4.5.9 -> 5.0.0.1
Date: Tue, 15 Dec 2026 08:17:04 +0000
Message-ID: <602680.patch.f88f1fe9894f@nixpkgs.nixlore.dev>
In-Reply-To: <602680@nixpkgs.nixlore.dev>
References: <602680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602680/commits/f88f1fe9894f5d0220f9fb9e8f37d1a3e5872f5f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nicolargo/glances/blob/v5.0.0.1/NEWS.rst

glances: pyinstrument dep is only required for dev, dropping it
defusedxml, packaging, pysnmp: removed upstream in 5.0
msgpack: web extra
httpx2, pytest-asyncio: check inputs

(cherry picked from commit 5ae7112a03a7ac8c6c195c78fa8ee544a764712c)
---
 pkgs/by-name/gl/glances/package.nix | 50 ++++++++++++++---------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index 9fc9da9888eb..f46849ac8510 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -11,16 +11,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "glances";
-  version = "4.5.9";
+  version = "5.0.0.1";
   pyproject = true;
 
-  disabled = python3Packages.isPyPy;
+  disabled = python3Packages.isPyPy || python3Packages.pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CvT9GQ29xXTVxC7V2nGmfDhHLsAtF61+XMMLG8cmHww=";
+    hash = "sha256-QmfOwV5IQzHPTbb6RsbNfuYEBVxflxZ0XccTwJ8U9Rs=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -41,18 +41,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies =
     with python3Packages;
     [
-      defusedxml
-      packaging
-      psutil
-      pyinstrument
-      pysnmp
       fastapi
-      uvicorn
-      requests
       jinja2
-      pyjwt
+      msgpack
       prometheus-client
+      psutil
+      pyjwt
+      requests
       shtab
+      uvicorn
     ]
     ++ [ which ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ hddtemp ];
@@ -65,32 +62,35 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       chevron
+      httpx2
       pysmart
+      pytest-asyncio
       pytestCheckHook
-      selenium
     ]
     ++ [
       podman
       which
     ];
 
+  # writable $XDG_CACHE_HOME in sandbox
+  preCheck = ''
+    export XDG_CACHE_HOME=$NIX_BUILD_TOP/xdg-cache
+    mkdir -p "$XDG_CACHE_HOME"
+  '';
+
   disabledTestPaths = [
-    # Message: Unable to obtain driver for chrome
-    "tests/test_webui.py"
+    # Requires a real browser via Playwright (skipped upstream when not
+    # installed, but disable explicitly to avoid depending on that)
+    "tests/test_webui_browser.py"
   ];
 
   disabledTests = [
-    # Upstream bug: diskio plugin doesn't check if args is None before accessing attributes
-    # Bug report: https://github.com/nicolargo/glances/issues/3429
-    "test_msg_curse_returns_list"
-    "test_msg_curse_with_max_width"
-    # Network test expects visible network interfaces
-    # Default config hides loopback and interfaces without IP (glances.conf)
-    # In Nix sandbox environment, this results in zero visible interfaces
-    "test_glances_api_plugin_network"
-    # Test always returns 3 plugin updates, but needs >=5 to not fail
-    # May be an upstream bug, see: https://github.com/nicolargo/glances/issues/3430
-    "test_perf_update"
+    # Spawns a `python -I` subprocess; isolated mode ignores PYTHONPATH, so
+    # the Nix site-packages (e.g. psutil) are not visible to it
+    "test_importing_glances_leaves_sys_path_alone"
+    # Spawns a subprocess with PYTHONPATH set to the repo root only, hiding
+    # the Nix site-packages ("psutil library not found")
+    "test_quitting_does_not_wait_for_the_llm_call"
     # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
     "test_pipe"
   ];
