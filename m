From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.opentelemetry-instrumentation-fastapi: disable tests that count spans
Date: Fri, 18 Dec 2026 23:03:14 +0000
Message-ID: <604439.patch.d6ac8bb44335@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/d6ac8bb443350bc54f583285b99990ac61bb9a89
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable span-count assertions broken by FastAPI 0.162.

Assisted-by: Devin SWE-2.1
---
 .../opentelemetry-instrumentation-fastapi/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
index fda9f730b5da..89b41e5db458 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
@@ -38,6 +38,17 @@ buildPythonPackage {
     requests
   ];
 
+  # FastAPI 0.162 emits native OpenTelemetry spans, breaking these span-count assertions.
+  disabledTestPaths = [
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIManualInstrumentation::test_sub_app_fastapi_call"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIManualInstrumentation::test_uninstrument_app"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIManualInstrumentation::test_uninstrument_app_after_instrument"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIFallback::test_no_instrumentation"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIHostHeaderURL::test_sub_app_fastapi_call"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIHostHeaderURLNewSemconv::test_sub_app_fastapi_call"
+    "instrumentation/opentelemetry-instrumentation-fastapi/tests/test_fastapi_instrumentation.py::TestFastAPIHostHeaderURLBothSemconv::test_sub_app_fastapi_call"
+  ];
+
   pythonImportsCheck = [ "opentelemetry.instrumentation.fastapi" ];
 
   meta = opentelemetry-instrumentation.meta // {
