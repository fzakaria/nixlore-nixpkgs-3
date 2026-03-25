From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.django-modern-rest: init at 0.16.0
Date: Wed, 25 Mar 2026 11:51:12 +0000
Message-ID: <503348.patch.18a325f0d7fd@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/18a325f0d7fd5b7e69505480e5103aa0f3118740
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115112.Gl_-1hMhZTddlHB8Or13q2oJCU3OwcGeSLTN-Ge76k4@z>

A REST framework for Django with types and async support.

Include the optional dependencies and bundled UI licenses. Use xmltodict
for the XML tests and fix the Color imports for pydantic-extra-types 2.11.0.

Skip schema fuzzing and Redis container tests, which need dependencies
unavailable in the build sandbox. Skip two XML checks that depend on
xmltodict-rs output.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 .../django-modern-rest/default.nix            | 192 ++++++++++++++++++
 .../django-modern-rest/smoke-test.py          |  60 ++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 254 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-modern-rest/default.nix
 create mode 100644 pkgs/development/python-modules/django-modern-rest/smoke-test.py

diff --git a/pkgs/development/python-modules/django-modern-rest/default.nix b/pkgs/development/python-modules/django-modern-rest/default.nix
new file mode 100644
index 000000000000..4341f5d6fd89
--- /dev/null
+++ b/pkgs/development/python-modules/django-modern-rest/default.nix
@@ -0,0 +1,192 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+  pythonOlder,
+  runCommand,
+
+  # build-system
+  hatchling,
+  hatch-fancy-pypi-readme,
+
+  # dependencies
+  django,
+  typing-extensions,
+
+  # optional-dependencies
+  msgspec,
+  pydantic,
+  pydantic-extra-types,
+  pyjwt,
+  openapi-spec-validator,
+  polyfactory,
+  pyyaml,
+  attrs,
+
+  # tests
+  dirty-equals,
+  dj-database-url,
+  django-allauth,
+  django-csp,
+  faker,
+  freezegun,
+  inline-snapshot,
+  orjson,
+  phonenumbers,
+  punq,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-django,
+  pytest-freezer,
+  pytest-randomly,
+  pytest-timeout,
+  pytest-xdist,
+  syrupy,
+  xmltodict,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-modern-rest";
+  version = "0.16.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "wemake-services";
+    repo = "django-modern-rest";
+    tag = finalAttrs.version;
+    hash = "sha256-MmN1eX6to6hqUgafJHPRC0gUXdDJBYcWDogSsA/3WJ4=";
+  };
+
+  postPatch = ''
+    # xmltodict-rs is not packaged in nixpkgs; xmltodict is API-compatible
+    # for the parse/unparse calls used here.
+    substituteInPlace \
+      tests/infra/xml_format.py \
+      django_test_app/server/apps/negotiations/views.py \
+      --replace-fail "import xmltodict_rs as xmltodict" "import xmltodict"
+
+    # pydantic-extra-types 2.11.0 does not export Color at the package root.
+    substituteInPlace \
+      tests/test_unit/test_plugins/test_pydantic/test_complex_pydantic_fields.py \
+      tests/test_unit/test_plugins/test_pydantic/test_pydantic_dataclasses.py \
+      tests/test_unit/test_plugins/test_pydantic/test_pydantic_snapshots.py \
+      --replace-fail "from pydantic_extra_types import Color" "from pydantic_extra_types.color import Color"
+  '';
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = [
+    django
+    typing-extensions
+  ];
+
+  # The wheel only includes the project's own license.
+  postInstall = ''
+    install -Dm644 licenses/*.txt -t "$out/share/doc/${finalAttrs.pname}/licenses"
+  '';
+
+  optional-dependencies = {
+    msgspec = [ msgspec ];
+    # The timezone extra only adds tzdata on Windows.
+    pydantic = [
+      pydantic
+      pydantic-extra-types
+    ]
+    ++ pydantic.optional-dependencies.email;
+    jwt = [ pyjwt ] ++ pyjwt.optional-dependencies.crypto;
+    openapi = [
+      openapi-spec-validator
+      polyfactory
+      pyyaml
+    ];
+    attrs = [
+      msgspec
+      attrs
+    ];
+  };
+
+  nativeCheckInputs = [
+    dirty-equals
+    dj-database-url
+    django-allauth
+    django-csp
+    faker
+    freezegun
+    inline-snapshot
+    orjson
+    phonenumbers
+    punq
+    pytestCheckHook
+    pytest-asyncio
+    pytest-django
+    pytest-freezer
+    pytest-randomly
+    pytest-timeout
+    pytest-xdist
+    syrupy
+    xmltodict
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  enabledTestPaths = [ "tests" ];
+
+  pytestFlags = [
+    # Coverage and tracecov are only needed for upstream's CI.
+    "--override-ini"
+    "addopts="
+  ];
+
+  disabledTestPaths = [
+    # Schema fuzzing requires schemathesis, which is not packaged in nixpkgs.
+    "tests/test_integration/test_openapi/test_schema.py"
+    # These integration tests need Docker to start Redis containers.
+    "tests/test_integration/test_throttling"
+  ];
+
+  disabledTests = [
+    # These XML rendering checks expect xmltodict-rs whitespace.
+    "test_sse_negotiation"
+    # error message for invalid XML differs between xmltodict (expat) and
+    # xmltodict-rs ("unclosed token" vs "unclosed element(s) found")
+    "test_negotiation_invalid_xml"
+  ];
+
+  pythonImportsCheck = [ "dmr" ];
+
+  passthru.tests.smoke =
+    runCommand "django-modern-rest-smoke-test"
+      {
+        nativeBuildInputs = [
+          (python.withPackages (
+            _: [ finalAttrs.finalPackage ] ++ finalAttrs.passthru.optional-dependencies.msgspec
+          ))
+        ];
+      }
+      ''
+        python ${./smoke-test.py}
+        touch "$out"
+      '';
+
+  meta = {
+    changelog = "https://github.com/wemake-services/django-modern-rest/releases/tag/${finalAttrs.version}";
+    description = "Modern REST framework for Django with types and async support";
+    homepage = "https://github.com/wemake-services/django-modern-rest";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      obfuscatedCode # Bundled, minified OpenAPI UI assets.
+    ];
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        asl20
+      ];
+    maintainers = with lib.maintainers; [ sesav ];
+  };
+})
diff --git a/pkgs/development/python-modules/django-modern-rest/smoke-test.py b/pkgs/development/python-modules/django-modern-rest/smoke-test.py
new file mode 100644
index 000000000000..cc2d9bbb5d64
--- /dev/null
+++ b/pkgs/development/python-modules/django-modern-rest/smoke-test.py
@@ -0,0 +1,60 @@
+import asyncio
+from http import HTTPStatus
+
+import django
+import msgspec
+from django.conf import settings
+
+settings.configure(
+    SECRET_KEY="nixpkgs-test",
+    ROOT_URLCONF=__name__,
+    ALLOWED_HOSTS=["testserver"],
+    INSTALLED_APPS=["dmr"],
+)
+django.setup()
+
+from django.test import AsyncClient, Client
+from django.urls import path
+
+from dmr import Body, Controller
+from dmr.plugins.msgspec import MsgspecSerializer
+
+
+class Message(msgspec.Struct):
+    text: str
+
+
+class SyncController(Controller[MsgspecSerializer]):
+    def post(self, parsed_body: Body[Message]) -> Message:
+        return parsed_body
+
+
+class AsyncController(Controller[MsgspecSerializer]):
+    async def post(self, parsed_body: Body[Message]) -> Message:
+        return parsed_body
+
+
+urlpatterns = [
+    path("sync/", SyncController.as_view()),
+    path("async/", AsyncController.as_view()),
+]
+
+response = Client().post(
+    "/sync/", {"text": "hello"}, content_type="application/json"
+)
+assert response.status_code == HTTPStatus.CREATED, response.content
+assert response.json() == {"text": "hello"}
+
+response = Client().post("/sync/", {}, content_type="application/json")
+assert response.status_code == HTTPStatus.BAD_REQUEST, response.content
+
+
+async def check_async():
+    response = await AsyncClient().post(
+        "/async/", {"text": "hello"}, content_type="application/json"
+    )
+    assert response.status_code == HTTPStatus.CREATED, response.content
+    assert response.json() == {"text": "hello"}
+
+
+asyncio.run(check_async())
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29b410292aa6..14c35639e667 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4891,6 +4891,8 @@ self: super: with self; {
 
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
+  django-modern-rest = callPackage ../development/python-modules/django-modern-rest { };
+
   django-money = callPackage ../development/python-modules/django-money { };
 
   django-mptt = callPackage ../development/python-modules/django-mptt { };
