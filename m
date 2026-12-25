From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe: 3.2.7 -> 3.2.9
Date: Fri, 25 Dec 2026 20:43:45 +0000
Message-ID: <607375.patch.f164193f9102@nixpkgs.nixlore.dev>
In-Reply-To: <607375@nixpkgs.nixlore.dev>
References: <607375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607375/commits/f164193f910272090c0756d3da443c72030b1652
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.2.7...v3.2.9

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.2.9/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix      | 27 +++---
 .../support-legacy-otlp-exporter.patch        | 95 +++++++++++++++++++
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix      |  2 +-
 .../mistralai-vibe-harness/default.nix        |  4 +-
 4 files changed, 110 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/mi/mistral-vibe/support-legacy-otlp-exporter.patch

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 6f997c80ce96..d729fbcde793 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,19 +15,22 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.7";
+  version = "3.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rraFrAqBwbtKldgseTV3F/VSdCgjoGI8NeGIPeqNYhU=";
+    hash = "sha256-Jr0jh87Kdso+/gOH7TAIJZElKSw5OrUPnJ7IzuLpKIM=";
   };
 
   patches = [
     # os.nice() fails with EPERM in the sandbox
     ./tolerate-unavailable-nice.patch
+
+    # OTLP exporters before 1.45 have no `_transport` parameter
+    ./support-legacy-otlp-exporter.patch
   ];
 
   postPatch =
@@ -81,8 +84,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRemoveDeps = [
     # Not packaged in nixpkgs, and not imported by vibe
     "opentelemetry-exporter-otlp-common"
-    # Not packaged in nixpkgs, and not imported by vibe
-    "mistralai-otel-observability"
   ];
   dependencies =
     with python3Packages;
@@ -130,6 +131,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mcp-types
       miniaudio
       mistralai
+      mistralai-otel-observability
       mistralai-vibe-harness
       more-itertools
       opentelemetry-api
@@ -213,22 +215,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   disabledTests = [
-    # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
-    "test_orchestrator_deepcopies_and_stays_functional"
-
-    # Both writes land in the same coarse filesystem timestamp tick, so the
-    # (device, inode, mtime, size) fingerprint does not change
-    "test_changes_when_file_changes"
-
-    # TypeError: OTLPSpanExporter.__init__() got an unexpected keyword argument '_transport'
-    # (requires opentelemetry-exporter-otlp-proto-http>=1.45.0)
-    "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
-
     # Both Sentry's asyncio integration and the ACP handler capture the same exception.
     "test_acp_session_counts_a_failed_request"
 
     # Python 3.14's Path.resolve() no longer raises on symlink loops
     "test_file_effect_inside_a_symlink_loop_has_no_location"
+
+    # Directory permission checks are ineffective in the Nix sandbox
+    "test_has_keyring_backend_handles_real_unreadable_and_malformed_keyringrc"
+
+    # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
+    "test_orchestrator_deepcopies_and_stays_functional"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The killed shell's stdout does not close in time (TimeoutError)
diff --git a/pkgs/by-name/mi/mistral-vibe/support-legacy-otlp-exporter.patch b/pkgs/by-name/mi/mistral-vibe/support-legacy-otlp-exporter.patch
new file mode 100644
index 000000000000..c5451f8fae62
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/support-legacy-otlp-exporter.patch
@@ -0,0 +1,95 @@
+--- a/vibe/app_server/_otel.py
++++ b/vibe/app_server/_otel.py
+@@ -229,9 +229,49 @@
+             def is_connection_error(self, exception: Exception | None) -> bool:
+                 return self._inner.is_connection_error(exception)
+ 
+-        return OTLPSpanExporter(
+-            endpoint=url, _transport=_FilteredTransport(OidcOTelTransport())
+-        )
++        transport = _FilteredTransport(OidcOTelTransport())
++        try:
++            return OTLPSpanExporter(endpoint=url, _transport=transport)
++        except TypeError as error:
++            # OTLP exporters before 1.45 accept only requests.Session.
++            if "_transport" not in str(error):
++                raise
++
++            import requests
++
++            # OIDC owns TLS setup; legacy verify/cert kwargs are unused.
++            class _OidcSession(requests.Session):
++                def post(
++                    self,
++                    url: str,
++                    data: bytes | None = None,
++                    *,
++                    headers: dict[str, str] | None = None,
++                    timeout: float | None = None,
++                    **kwargs: object,
++                ) -> requests.Response:
++                    result = transport.request(
++                        "POST",
++                        url,
++                        headers={**self.headers, **(headers or {})},
++                        timeout=timeout,
++                        data=data,
++                    )
++                    if result_error := getattr(result, "error", None):
++                        raise requests.exceptions.RequestException(result_error)
++                    response = requests.Response()
++                    response.status_code = result.status_code or 500
++                    response.reason = result.reason
++                    response.url = url
++                    response.headers = getattr(result, "headers", dict)()
++                    response._content = getattr(result, "content", lambda: b"")()
++                    return response
++
++                def close(self) -> None:
++                    transport.close()
++                    super().close()
++
++            return OTLPSpanExporter(endpoint=url, session=_OidcSession())
+ 
+     import requests
+ 
+--- a/tests/setup/auth/test_oidc_endpoints.py
++++ b/tests/setup/auth/test_oidc_endpoints.py
+@@ -3,7 +3,6 @@
+ from unittest.mock import AsyncMock, patch
+ 
+ import httpx2
+-from opentelemetry.exporter.otlp.proto.http.trace_exporter import OTLPSpanExporter
+ from opentelemetry.sdk.trace.export import SpanExportResult
+ from pydantic import SecretStr
+ import pytest
+@@ -11,7 +10,11 @@
+ from tests.app_server._helpers import setup_client
+ from tests.conftest import build_test_vibe_config
+ from vibe.app_server._dispatch import RequestFailure
+-from vibe.app_server._otel import ProcessOtel
++from vibe.app_server._otel import (
++    ProcessOtel,
++    _ExportTarget,
++    _build_strict_span_exporter,
++)
+ from vibe.app_server._setup_oidc import SetupOidcHandler
+ from vibe.core.config.otel import OtelConfig
+ from vibe.setup.auth import _oidc_runtime
+@@ -100,10 +103,12 @@
+ 
+     monkeypatch.setattr(VibeAsyncHTTPClient, "__init__", init)
+     # Locked OTel exporter's HTTP transport seam calls request for each batch.
+-    exporter = OTLPSpanExporter(
+-        endpoint="https://api.mistral.ai/telemetry/v1/traces",
+-        headers={"authorization": "Bearer stale-lowercase"},
+-        _transport=OidcOTelTransport(),
++    exporter = _build_strict_span_exporter(
++        _ExportTarget(
++            endpoint="https://api.mistral.ai/telemetry",
++            headers={"authorization": "Bearer stale-lowercase"},
++            use_cli_oidc=True,
++        )
+     )
+     assert exporter.export([]) == SpanExportResult.SUCCESS
+     current[0] = tokens.model_copy(update={"id_token": SecretStr("renewed-id-token")})
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index bd22c2fbadf5..1e899baee962 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-pfmkeQnKLT1oNUpX3vuro0Q8ONPMzFVS5FNspbnl7V8=";
+  cargoHash = "sha256-Yfvq74Xeda08jp0lTEZfbfipb3YXAJQPI5pisFSuQCg=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
index 4c29e95556c4..f8b6dcb64166 100644
--- a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai-vibe-harness";
-  version = "0.1.49";
+  version = "0.1.53";
   pyproject = true;
 
   # The source lives in a private monorepo, only the sdist is published
   src = fetchPypi {
     pname = "mistralai_vibe_harness";
     inherit (finalAttrs) version;
-    hash = "sha256-KyEOjp0iOdSNENaJbXGCLtZO63QZ73kUHFBZNEoIkk0=";
+    hash = "sha256-UPwYr5eSTfjjfyJpUWfFabW1w40lT25dkWag9T/dza0=";
   };
 
   cargoRoot = "harness/core";
