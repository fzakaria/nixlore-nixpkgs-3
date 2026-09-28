From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datamodel-code-generator: 0.71.0 -> 0.115.0
Date: Mon, 28 Sep 2026 12:22:22 +0000
Message-ID: <567856.patch.97f65ca1592f@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856/commits/97f65ca1592fc47a557137d88a135b16caa4cdca
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added new dependencies for tests
- Added new optional dependencies
- Disabled tests that are not about the module (CI, doc generation, etc...)
- Disabled some tests because of https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7787. Will be re-enabled as soon as https://github.com/NixOS/nixpkgs/pull/585214 reaches `master`.
- Tests: Created a patch for `PYTHONPATH` usage.
- Tests: Created a patch for `inline-shapshot` (see https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7792 for details).
---
 .devcontainer/devcontainer-lock.json          |  19 ++
 .../01-fix-tests.patch                        | 152 +++++++++++++++
 .../datamodel-code-generator/default.nix      | 173 +++++++++++++++---
 3 files changed, 323 insertions(+), 21 deletions(-)
 create mode 100644 .devcontainer/devcontainer-lock.json
 create mode 100644 pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch

diff --git a/.devcontainer/devcontainer-lock.json b/.devcontainer/devcontainer-lock.json
new file mode 100644
index 000000000000..b9d814487bc2
--- /dev/null
+++ b/.devcontainer/devcontainer-lock.json
@@ -0,0 +1,19 @@
+{
+  "features": {
+    "ghcr.io/anthropics/devcontainer-features/claude-code:1.0": {
+      "version": "1.0.5",
+      "resolved": "ghcr.io/anthropics/devcontainer-features/claude-code@sha256:cfc2e7d3e9fd3b9b01f8d5cb158508a884c8c0ede2e23ed10f32dea5d4ffe69a",
+      "integrity": "sha256:cfc2e7d3e9fd3b9b01f8d5cb158508a884c8c0ede2e23ed10f32dea5d4ffe69a"
+    },
+    "ghcr.io/devcontainers/features/nix:1": {
+      "version": "1.4.1",
+      "resolved": "ghcr.io/devcontainers/features/nix@sha256:525789b2fead31ab36aa2f6fc8d2b62c5cdb5105714233c55afe77588d054dca",
+      "integrity": "sha256:525789b2fead31ab36aa2f6fc8d2b62c5cdb5105714233c55afe77588d054dca"
+    },
+    "ghcr.io/devcontainers/features/node:2": {
+      "version": "2.1.2",
+      "resolved": "ghcr.io/devcontainers/features/node@sha256:20ac718cc67e7999a9d3fbb8387f1a3a5d53ecbd41fe7c075ebadb8e9b431b17",
+      "integrity": "sha256:20ac718cc67e7999a9d3fbb8387f1a3a5d53ecbd41fe7c075ebadb8e9b431b17"
+    }
+  }
+}
diff --git a/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch b/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
new file mode 100644
index 000000000000..a94c71d9aeff
--- /dev/null
+++ b/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
@@ -0,0 +1,152 @@
+diff --git a/tests/api_generation/scenarios/client_protocol_contracts.py b/tests/api_generation/scenarios/client_protocol_contracts.py
+index d28ba8a..52ee381 100644
+--- a/tests/api_generation/scenarios/client_protocol_contracts.py
++++ b/tests/api_generation/scenarios/client_protocol_contracts.py
+@@ -152,7 +152,7 @@ def _imports(package: ModuleType, lines: list[str]) -> None:
+     root = Path(location).parent.parent
+     for probe in (_IMPORT_PROBE, _CLIENT_PROBE):
+         completed = subprocess.run(
+-            [sys.executable, "-I", "-c", probe, str(root), package.__name__],
++            [sys.executable, "-sP", "-c", probe, str(root), package.__name__],
+             check=True,
+             capture_output=True,
+             text=True,
+diff --git a/tests/api_generation/scenarios/client_retry_options.py b/tests/api_generation/scenarios/client_retry_options.py
+index 1ea99fd..7772b86 100644
+--- a/tests/api_generation/scenarios/client_retry_options.py
++++ b/tests/api_generation/scenarios/client_retry_options.py
+@@ -178,7 +178,7 @@ for name in ("RetryOptions", "RequestOptions", "ServerSelection"):
+ print("  optional-free public options=" + str(not any(name in sys.modules for name in blocked)))
+ """
+     result = subprocess.run(
+-        [sys.executable, "-I", "-c", script, str(Path(package.__file__).parent.parent), package.__name__],
++        [sys.executable, "-sP", "-c", script, str(Path(package.__file__).parent.parent), package.__name__],
+         check=True,
+         capture_output=True,
+         text=True,
+diff --git a/tests/api_generation/scenarios/client_sockets.py b/tests/api_generation/scenarios/client_sockets.py
+index 4f03300..d81e2c8 100644
+--- a/tests/api_generation/scenarios/client_sockets.py
++++ b/tests/api_generation/scenarios/client_sockets.py
+@@ -677,7 +677,7 @@ def _imports(package: ModuleType, lines: list[str]) -> None:
+     """Import a WebSocket package, its plans, and a client's helpers in a fresh process that never loads websockets."""
+     location = Path(str(package.__file__)).parent.parent
+     completed = subprocess.run(
+-        [sys.executable, "-I", "-c", _IMPORT_PROBE, str(location), package.__name__],
++        [sys.executable, "-sP", "-c", _IMPORT_PROBE, str(location), package.__name__],
+         check=True,
+         capture_output=True,
+         text=True,
+diff --git a/tests/api_generation/scenarios/client_webhook_adapters.py b/tests/api_generation/scenarios/client_webhook_adapters.py
+index fda2a16..0f9beba 100644
+--- a/tests/api_generation/scenarios/client_webhook_adapters.py
++++ b/tests/api_generation/scenarios/client_webhook_adapters.py
+@@ -368,7 +368,7 @@ def imports(package: ModuleType, lines: list[str], modules: tuple[str, ...]) ->
+     models_file = f"{package.__name__}_models.py"
+     models = next(parent for parent in (source, *source.parents) if (parent / models_file).is_file())
+     completed = subprocess.run(
+-        [sys.executable, "-I", "-c", _IMPORT_PROBE, str(models), str(source), package.__name__, *modules],
++        [sys.executable, "-sP", "-c", _IMPORT_PROBE, str(models), str(source), package.__name__, *modules],
+         check=True,
+         capture_output=True,
+         text=True,
+diff --git a/tests/api_generation/scenarios/client_webhook_contracts.py b/tests/api_generation/scenarios/client_webhook_contracts.py
+index e278c6a..e66070d 100644
+--- a/tests/api_generation/scenarios/client_webhook_contracts.py
++++ b/tests/api_generation/scenarios/client_webhook_contracts.py
+@@ -48,7 +48,7 @@ def _imports(package: ModuleType, lines: list[str]) -> None:
+         raise RuntimeError(msg)
+     root = Path(location).parent.parent
+     completed = subprocess.run(
+-        [sys.executable, "-I", "-c", _IMPORT_PROBE, str(root), package.__name__],
++        [sys.executable, "-sP", "-c", _IMPORT_PROBE, str(root), package.__name__],
+         check=True,
+         capture_output=True,
+         text=True,
+diff --git a/tests/api_generation/scenarios/client_webhooks.py b/tests/api_generation/scenarios/client_webhooks.py
+index 4f99350..9f39e5d 100644
+--- a/tests/api_generation/scenarios/client_webhooks.py
++++ b/tests/api_generation/scenarios/client_webhooks.py
+@@ -357,7 +357,7 @@ def imports(package: ModuleType, lines: list[str], helper: str, modules: tuple[s
+     models_file = f"{package.__name__}_models.py"
+     models = next(parent for parent in (source, *source.parents) if (parent / models_file).is_file())
+     completed = subprocess.run(
+-        [sys.executable, "-I", "-c", _IMPORT_PROBE, str(models), str(source), package.__name__, helper, *modules],
++        [sys.executable, "-sP", "-c", _IMPORT_PROBE, str(models), str(source), package.__name__, helper, *modules],
+         check=True,
+         capture_output=True,
+         text=True,
+diff --git a/tests/main/jsonschema/test_main_jsonschema.py b/tests/main/jsonschema/test_main_jsonschema.py
+index 3a04228..60e72fd 100644
+--- a/tests/main/jsonschema/test_main_jsonschema.py
++++ b/tests/main/jsonschema/test_main_jsonschema.py
+@@ -33118,7 +33118,7 @@ def test_main_nesting_within_recursion_limit(
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+@@ -33154,7 +33154,7 @@ def test_main_name_allof_union_members_after_branches_of_a_root_in_a_fresh_proce
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_error_messages.py b/tests/main/test_error_messages.py
+index e325b4e..087242b 100644
+--- a/tests/main/test_error_messages.py
++++ b/tests/main/test_error_messages.py
+@@ -2201,7 +2201,7 @@ def test_dangling_local_ref_warning_is_filtered_as_the_package(tmp_path: Path) -
+         capture_output=True,
+         check=False,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(package.parent), "PYTHONWARNINGS": "error:::datamodel_code_generator"},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}", "PYTHONWARNINGS": "error:::datamodel_code_generator"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_main_watch.py b/tests/main/test_main_watch.py
+index 2b1511f..00630d0 100644
+--- a/tests/main/test_main_watch.py
++++ b/tests/main/test_main_watch.py
+@@ -2945,7 +2945,7 @@ def test_regular_generation_does_not_load_watch_dependency_collector(tmp_path: P
+         WATCH_DATA_PATH.parent / "python/custom_formatters/reloadable_watch.py",
+         formatter_directory / "normal_formatter.py",
+     )
+-    environment = {**os.environ, "PYTHONPATH": f"{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
++    environment = {**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
+     formatter_script = """\
+ import sys
+ from datamodel_code_generator.format import CodeFormatter, Formatter, PythonVersionMin
+diff --git a/tests/main/test_migration_warnings.py b/tests/main/test_migration_warnings.py
+index 6544b78..41b13f1 100644
+--- a/tests/main/test_migration_warnings.py
++++ b/tests/main/test_migration_warnings.py
+@@ -279,7 +279,7 @@ def test_cli_notices_name_the_package(tmp_path: Path) -> None:
+     notice = next(item for item in recorded if "--use-annotated is recommended" in str(item.message))
+     env = {
+         **{key: value for key, value in os.environ.items() if key != "PYTHONWARNINGS"},
+-        "PYTHONPATH": str(package.parent),
++        "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}",
+     }
+     entry_points = {
+         "console script": ["-c", "import sys; from datamodel_code_generator.__main__ import main; sys.exit(main())"],
+diff --git a/tests/test_resolver.py b/tests/test_resolver.py
+index b8e92b5..2f25785 100644
+--- a/tests/test_resolver.py
++++ b/tests/test_resolver.py
+@@ -312,7 +312,7 @@ def test_model_resolver_pickles_are_compatible_across_the_resolver_state_rename(
+             [sys.executable, str(MODEL_RESOLVER_PICKLE_HELPER), direction, str(pickle_path)],
+             check=True,
+             capture_output=True,
+-            env={**os.environ, "PYTHONPATH": str(Path(__file__).parent.parent)},
++            env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).parent.parent)}"},
+             text=True,
+         )
+         outputs.append(result.stdout)
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index beea7dc6ae09..5f8dfb2f188d 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -9,22 +9,28 @@
 
   # dependencies
   argcomplete,
-  black,
   genson,
   inflect,
-  isort,
   jinja2,
   packaging,
   pydantic,
   pyyaml,
+  typing-extensions,
 
   # optional-dependencies
+  # black:
+  black,
   # debug:
   pysnooper,
   # graphql:
   graphql-core,
   # http:
+  certifi,
   httpx,
+  # httpx2:
+  httpx2,
+  # isort
+  isort,
   # protobuf:
   grpcio-tools,
   # ruff:
@@ -36,6 +42,7 @@
   watchfiles,
 
   # tests
+  cryptography,
   email-validator,
   hypothesis,
   hypothesis-jsonschema,
@@ -45,20 +52,42 @@
   pytest-mock,
   pytest-timeout,
   pytest-xdist,
-  pytestCheckHook,
+  python-ulid,
   time-machine,
+  lxml,
+  trustme,
+  coverage,
+  covdefaults,
+  openssl,
+  # tests: upstream's `client` and `fastapi` dependency groups
+  fastapi,
+  mcp,
+  python-multipart,
+  uvicorn,
+  websockets,
+  pytestCheckHook,
 }:
 
+let
+  # For the conformance tests, which validate the suite's instances with the models generated
+  # from its schemas. The commit is the one that tests/main/payload_validation/json_schema_suite.py pins.
+  json-schema-test-suite = fetchFromGitHub {
+    owner = "json-schema-org";
+    repo = "JSON-Schema-Test-Suite";
+    rev = "fe8c2f0de2041943975932b6bf4bd882625b6cfb";
+    hash = "sha256-5lrCvK3JPrnEq56z+LpxTGXkskkWy4v3jM6C52RvjpM=";
+  };
+in
 buildPythonPackage (finalAttrs: {
   pname = "datamodel-code-generator";
-  version = "0.71.0";
+  version = "0.115.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datamodel-code-generator";
     repo = "datamodel-code-generator";
     tag = finalAttrs.version;
-    hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
+    hash = "sha256-FuCDIur4HXJO9MGUX6M9p2E3Lgp9ratULDLve/pgkok=";
   };
 
   build-system = [
@@ -76,24 +105,34 @@ buildPythonPackage (finalAttrs: {
     packaging
     pydantic
     pyyaml
+    typing-extensions
   ];
 
   optional-dependencies = lib.fix (self: {
+    argcomplete = [ argcomplete ];
+    black = [ black ];
     debug = [ pysnooper ];
+    genson = [ genson ];
     graphql = [ graphql-core ];
-    http = [ httpx ];
+    http = [
+      certifi
+      httpx
+    ];
+    httpx2 = [ httpx2 ];
+    isort = [ isort ];
+    jinja2 = [ jinja2 ];
     protobuf = [ grpcio-tools ];
     ruff = [ ruff ];
     validation = [
+      certifi
       openapi-spec-validator
       prance
     ];
-    watch = [
-      watchfiles
-    ];
+    watch = [ watchfiles ];
   });
 
   nativeCheckInputs = [
+    cryptography
     email-validator
     hypothesis
     hypothesis-jsonschema
@@ -103,28 +142,120 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
     pytest-timeout
     pytest-xdist
-    pytestCheckHook
+    python-ulid
     time-machine
+    lxml
+    trustme
+    # The following is needed to run some tests that
+    # leverage coverage to check code execution.
+    coverage
+    covdefaults
+    # Needed by tests/test_http_https.py to hash a CA directory
+    openssl
+    # Upstream's `client` and `fastapi` dependency groups, needed by tests/api_generation/
+    fastapi
+    mcp
+    python-multipart
+    uvicorn
+    websockets
+    pytestCheckHook
   ]
+  ++ httpx2.optional-dependencies.http2
+  ++ httpx2.optional-dependencies.ws
+  ++ jsonschema.optional-dependencies.format-nongpl
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
-    # remote testing, name resolution failure.
-    "test_openapi_parser_parse_remote_ref"
-
-    # ruff formatting changed, causing errors such as
-    #   Failed: Output mismatch
-    #   AssertionError: Content mismatch for ...
-    "test_no_use_type_checking_imports"
-    "test_ruff_batch_formatting_directory"
-    "test_ruff_check_and_format_combined"
-    "test_ruff_check_only"
-    "test_type_checking_imports_default_to_runtime_imports_for_modular_pydantic_ruff"
+    # Needs msgspec >= 0.22 for Python 3.14 deferred annotations; nixpkgs has 0.21.1
+    "test_type_statement_forward_references and native_deferred and msgspec"
+    # NOTE: Some timing-sensitive tests may time out when the builder is under heavy load,
+    # e.g. test_watch_cli_regenerates_when_a_symlinked_input_is_repointed and
+    # test_watch_cli_regenerates_when_a_symlinked_input_directory_is_repointed,
+    # which wait for the watcher to regenerate. They pass on a less busy host.
+  ];
+
+  disabledTestPaths = [
+    # Upstream's release benchmark tooling; one test also requires node.js.
+    "tests/test_build_release_benchmark_docs_script.py"
+    # Fail with pydantic 2.13 (upstream tests with 2.14):
+    # pydantic 2.11 to 2.13 overflow the stack (segfault) building a model that names its type alias back
+    "tests/main/jsonschema/test_plain_alias_for_recursive_models.py::test_recursive_model_alias_kept[default]"
+    # pydantic < 2.14.1 ignores the `closed` a TypedDict inherits
+    "tests/main/jsonschema/test_root_model_type_alias_map_roots.py::test_keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict]"
+    # the output of a model read by name writes the aliases as field names
+    "tests/test_input_model.py::test_input_model_unserializable_field_of_written_property"
+    "tests/test_input_model.py::test_input_model_unserializable_types_validate[arbitrary-class]"
+    "tests/test_input_model.py::test_input_model_unserializable_types_validate[by-name]"
+    # the generated packages import pydantic.MISSING, which is public from pydantic 2.14
+    "tests/api_generation/test_client_runtime.py::test_client_runtime[collapsed-nullable-discriminator]"
+    "tests/api_generation/test_client_runtime.py::test_client_runtime[mapping-annotations]"
+    "tests/api_generation/test_client_runtime.py::test_client_runtime[nested-nullable-discriminator]"
+    # the model reads a string as the bytes root model (`Blob2(root=b'aa')`)
+    "tests/main/jsonschema/test_main_jsonschema.py::test_main_bytes_root_pattern_beside_union[None]"
+
+    # The rest test upstream's development tooling, not the package:
+    # scripts/ (docs builders, release, changelog and CI helpers), which is not installed
+    "tests/test_*_script.py"
+    # documentation, and the docs of the bundled agent skill
+    "tests/test_docs_*.py"
+    "tests/cli_doc"
+    "tests/skills"
+    # release workflow and change records
+    "tests/test_change_records.py"
+    "tests/test_release_draft_workflow.py"
+    "tests/test_repository_transfer.py"
+    "tests/main/test_shape_compositions.py::test_a_seeded_difference_is_found_unless_a_record_covers_it"
+    "tests/main/test_shape_compositions.py::test_a_run_refuses_what_the_gate_would_fail"
+    "tests/main/test_shape_compositions.py::test_a_run_refuses_a_selector_that_names_an_unreleased_option"
+    "tests/main/test_shape_compositions.py::test_an_identity_run_that_compared_nothing_fails"
+    # CI, pre-commit and source-tree checks
+    "tests/test_ci_workflow.py"
+    "tests/test_checks_are_run.py"
+    "tests/test_pre_commit_hooks.py"
+    "tests/test_source_model.py"
+    "tests/test_source_rules.py"
+    "tests/test_architecture_boundaries.py"
+    "tests/test_decision_homes.py"
+    "tests/test_legacy_rows.py"
+    "tests/test_package_metadata.py"
+    "tests/parser/test_generation_store_usage.py"
+    # self-tests of the test suite's own helpers
+    "tests/test_assert_helper_usage.py"
+    "tests/test_conftest_helpers.py"
+    "tests/test_capabilities.py"
+    "tests/checks/test_checks.py"
+    "tests/test_generated_import_closure.py"
+    # memory measurement tooling
+    "tests/main/test_memory.py"
+  ];
+
+  disabledTestMarks = [
+    # Performance & benchmark tests
+    "benchmark"
+    "perf"
+  ];
+
+  patches = [
+    # Subprocesses of the tests replace PYTHONPATH or ignore it (`python -I`),
+    # but it is where nixpkgs puts the dependencies.
+    ./01-fix-tests.patch
   ];
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 
+  # The tests are run with the builtin formatter, which is not the default, as it is done in the upstream.
+  # https://github.com/datamodel-code-generator/datamodel-code-generator/blob/34f144ff3569ef7525c1718a5d818841ed2cc43a/tox.ini#L135
+  preCheck = ''
+    export DATAMODEL_CODE_GENERATOR_TEST_DEFAULT_FORMATTER=builtin
+    export DATAMODEL_CODE_GENERATOR_EXPECTED_HTTP_BACKEND=httpx
+    # nixpkgs' OpenSSL reads NIX_SSL_CERT_FILE before SSL_CERT_FILE, which the HTTPS tests set to their own CA.
+    unset NIX_SSL_CERT_FILE
+    # Enables the JSON-Schema-Test-Suite conformance tests, on every draft as in upstream's scheduled CI
+    export JSON_SCHEMA_TEST_SUITE_PATH=${json-schema-test-suite}
+    export DCG_JSON_SCHEMA_SUITE_DRAFTS=all
+  '';
+
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
   meta = {
