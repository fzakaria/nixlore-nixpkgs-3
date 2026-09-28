From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datamodel-code-generator: 0.71.0 -> 0.111.0
Date: Mon, 28 Sep 2026 12:22:22 +0000
Message-ID: <567856.patch.5f8c49057816@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856/commits/5f8c4905781677b935fc4af9effd8ade1379074c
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
 .devcontainer/devcontainer-lock.json          |  19 +++
 .../01-fix-tests.patch                        | 152 +++++++++++++++++
 .../datamodel-code-generator/default.nix      | 156 +++++++++++++++---
 3 files changed, 306 insertions(+), 21 deletions(-)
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
index 000000000000..3bb1d28847ed
--- /dev/null
+++ b/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
@@ -0,0 +1,152 @@
+diff --git a/tests/api_generation/scenarios/client_protocol_contracts.py b/tests/api_generation/scenarios/client_protocol_contracts.py
+Sindex d28ba8a..52ee381 100644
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
+index 5961529..53749da 100644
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
+index dffe57f..bbbdb92 100644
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
+index 9c7aa40..940e36c 100644
+--- a/tests/main/jsonschema/test_main_jsonschema.py
++++ b/tests/main/jsonschema/test_main_jsonschema.py
+@@ -33802,7 +33802,7 @@ def test_main_nesting_within_recursion_limit(
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+@@ -33838,7 +33838,7 @@ def test_main_name_allof_union_members_after_branches_of_a_root_in_a_fresh_proce
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_error_messages.py b/tests/main/test_error_messages.py
+index 095e99e..91c960a 100644
+--- a/tests/main/test_error_messages.py
++++ b/tests/main/test_error_messages.py
+@@ -2251,7 +2251,7 @@ def test_dangling_local_ref_warning_is_filtered_as_the_package(tmp_path: Path) -
+         capture_output=True,
+         check=False,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(package.parent), "PYTHONWARNINGS": "error:::datamodel_code_generator"},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}", "PYTHONWARNINGS": "error:::datamodel_code_generator"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_main_watch.py b/tests/main/test_main_watch.py
+index 4d88a13..a0a64e8 100644
+--- a/tests/main/test_main_watch.py
++++ b/tests/main/test_main_watch.py
+@@ -3008,7 +3008,7 @@ def test_regular_generation_does_not_load_watch_dependency_collector(tmp_path: P
+         WATCH_DATA_PATH.parent / "python/custom_formatters/reloadable_watch.py",
+         formatter_directory / "normal_formatter.py",
+     )
+-    environment = {**os.environ, "PYTHONPATH": f"{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
++    environment = {**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
+     formatter_script = """\
+ import sys
+ from datamodel_code_generator.format import CodeFormatter, Formatter, PythonVersionMin
+diff --git a/tests/main/test_migration_warnings.py b/tests/main/test_migration_warnings.py
+index ac1997d..91302f0 100644
+--- a/tests/main/test_migration_warnings.py
++++ b/tests/main/test_migration_warnings.py
+@@ -285,7 +285,7 @@ def test_cli_notices_name_the_package(tmp_path: Path) -> None:
+     notice = next(item for item in recorded if "--use-annotated is recommended" in str(item.message))
+     env = {
+         **{key: value for key, value in os.environ.items() if key != "PYTHONWARNINGS"},
+-        "PYTHONPATH": str(package.parent),
++        "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}",
+     }
+     entry_points = {
+         "console script": ["-c", "import sys; from datamodel_code_generator.__main__ import main; sys.exit(main())"],
+diff --git a/tests/test_resolver.py b/tests/test_resolver.py
+index eba64a8..70d60d6 100644
+--- a/tests/test_resolver.py
++++ b/tests/test_resolver.py
+@@ -319,7 +319,7 @@ def test_model_resolver_pickles_are_compatible_across_the_resolver_state_rename(
+             [sys.executable, str(MODEL_RESOLVER_PICKLE_HELPER), direction, str(pickle_path)],
+             check=True,
+             capture_output=True,
+-            env={**os.environ, "PYTHONPATH": str(Path(__file__).parent.parent)},
++            env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).parent.parent)}"},
+             text=True,
+         )
+         outputs.append(result.stdout)
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index beea7dc6ae09..1e7a47ebb5ca 100644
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
@@ -45,20 +52,32 @@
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
 
 buildPythonPackage (finalAttrs: {
   pname = "datamodel-code-generator";
-  version = "0.71.0";
+  version = "0.111.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datamodel-code-generator";
     repo = "datamodel-code-generator";
     tag = finalAttrs.version;
-    hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
+    hash = "sha256-uJFiEd1ug567vaYUFBuFWOynhHBm6xzXmBy6EfFI7d8=";
   };
 
   build-system = [
@@ -76,24 +95,34 @@ buildPythonPackage (finalAttrs: {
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
@@ -103,28 +132,113 @@ buildPythonPackage (finalAttrs: {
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
+    # Expects python-multipart < 0.0.33, which did not normalize a media type in capitals
+    "tests/api_generation/test_fastapi_server.py::test_generated_client[forms]"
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
+  '';
+
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
   meta = {
