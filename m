From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.jupyterlab-server: 2.28.0 -> 2.29.0
Date: Fri, 01 Jan 2027 20:22:59 +0000
Message-ID: <610269.patch.33d0a6ee5333@nixpkgs.nixlore.dev>
In-Reply-To: <610269@nixpkgs.nixlore.dev>
References: <610269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610269/commits/33d0a6ee533372a1282b8a07625ab9952d137111
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-6
---
 .../jupyterlab-server/default.nix             | 15 +----
 .../fix-openapi-core-compat.patch             | 58 -------------------
 2 files changed, 2 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jupyterlab-server/fix-openapi-core-compat.patch

diff --git a/pkgs/development/python-modules/jupyterlab-server/default.nix b/pkgs/development/python-modules/jupyterlab-server/default.nix
index de8828aaa951..0ac837c54fdd 100644
--- a/pkgs/development/python-modules/jupyterlab-server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-server/default.nix
@@ -30,21 +30,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlab-server";
-  version = "2.28.0";
+  version = "2.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyterlab_server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/h25HBKt6maaxuZRK+VMVA0AqTZhQkDnGVDgBisQcCw=";
+    hash = "sha256-YKNvS7WuN4oWSVJd/vRJ3p8++6eqfU81YjqrTSmLBuw=";
   };
 
-  patches = [
-    # oopenapi-core changed their API, which breaks jupyterlab-server
-    ./fix-openapi-core-compat.patch
-  ];
-
   build-system = [
     hatchling
   ];
@@ -83,12 +78,6 @@ buildPythonPackage (finalAttrs: {
     "tests/test_translation_api.py"
   ];
 
-  disabledTests = [
-    # Constructs an HTTPServerRequest without start_line, which emits a
-    # DeprecationWarning since tornado 6.6; the test suite turns warnings into errors
-    "test_themes_handler"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/development/python-modules/jupyterlab-server/fix-openapi-core-compat.patch b/pkgs/development/python-modules/jupyterlab-server/fix-openapi-core-compat.patch
deleted file mode 100644
index 0b736618e12f..000000000000
--- a/pkgs/development/python-modules/jupyterlab-server/fix-openapi-core-compat.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff --git a/jupyterlab_server/spec.py b/jupyterlab_server/spec.py
-index 94347b9..6e0d7d4 100644
---- a/jupyterlab_server/spec.py
-+++ b/jupyterlab_server/spec.py
-@@ -9,17 +9,17 @@ import typing
- from pathlib import Path
- 
- if typing.TYPE_CHECKING:
--    from openapi_core.spec.paths import Spec
-+    from jsonschema_path import SchemaPath
- 
- HERE = Path(os.path.dirname(__file__)).resolve()
- 
- 
--def get_openapi_spec() -> Spec:
-+def get_openapi_spec() -> SchemaPath:
-     """Get the OpenAPI spec object."""
--    from openapi_core.spec.paths import Spec
-+    from jsonschema_path import SchemaPath
- 
-     openapi_spec_dict = get_openapi_spec_dict()
--    return Spec.from_dict(openapi_spec_dict)  # type:ignore[arg-type]
-+    return SchemaPath.from_dict(openapi_spec_dict)
- 
- 
- def get_openapi_spec_dict() -> dict[str, typing.Any]:
-diff --git a/jupyterlab_server/test_utils.py b/jupyterlab_server/test_utils.py
-index c1d8956..337bb53 100644
---- a/jupyterlab_server/test_utils.py
-+++ b/jupyterlab_server/test_utils.py
-@@ -13,8 +13,8 @@ from urllib.parse import parse_qs, urlparse
- 
- import tornado.httpclient
- import tornado.web
-+from jsonschema_path import SchemaPath
- from openapi_core import V30RequestValidator, V30ResponseValidator
--from openapi_core.spec.paths import Spec
- from openapi_core.validation.request.datatypes import RequestParameters
- from tornado.httpclient import HTTPRequest, HTTPResponse
- from werkzeug.datastructures import Headers, ImmutableMultiDict
-@@ -32,7 +32,7 @@ class TornadoOpenAPIRequest:
-     Converts a torando request to an OpenAPI one
-     """
- 
--    def __init__(self, request: HTTPRequest, spec: Spec):
-+    def __init__(self, request: HTTPRequest, spec: SchemaPath):
-         """Initialize the request."""
-         self.request = request
-         self.spec = spec
-@@ -76,7 +76,7 @@ class TornadoOpenAPIRequest:
-         # https://github.com/OAI/OpenAPI-Specification/issues/892
-         url = None
-         o = urlparse(self.request.url)
--        for path_ in self.spec["paths"]:
-+        for path_ in self.spec["paths"].keys():
-             if url:
-                 continue  # type:ignore[unreachable]
-             has_arg = "{" in path_
