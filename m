From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/52] python3Packages.anthropic_1: init at 1.17.0
Date: Sun, 04 Oct 2026 18:44:17 +0000
Message-ID: <570239.patch.85a1c1d9cdbd@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/85a1c1d9cdbd942da14b0b6bf9c0d09a9d62f798
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic_1/default.nix    | 148 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 150 insertions(+)
 create mode 100644 pkgs/development/python-modules/anthropic_1/default.nix

diff --git a/pkgs/development/python-modules/anthropic_1/default.nix b/pkgs/development/python-modules/anthropic_1/default.nix
new file mode 100644
index 000000000000..bdd7ceac3905
--- /dev/null
+++ b/pkgs/development/python-modules/anthropic_1/default.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+
+  # build-system
+  hatch-fancy-pypi-readme,
+  hatchling,
+
+  # dependencies
+  anyio,
+  docstring-parser,
+  httpx2,
+  jiter,
+  opentelemetry-api,
+  pydantic,
+  sniffio,
+  typing-extensions,
+
+  # optional dependencies
+  google-auth,
+  boto3,
+  botocore,
+  aiohttp,
+  httpx-aiohttp,
+
+  # tests
+  dirty-equals,
+  http-snapshot,
+  inline-snapshot,
+  nest-asyncio,
+  opentelemetry-sdk,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+  respx,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "anthropic";
+  version = "1.17.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anthropics";
+    repo = "anthropic-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A4MOxZKCsc9LFiVDH1pL6ejDchOopJ4jHQiZQAwfbVU=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'hatchling==' 'hatchling>='
+  '';
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = [
+    anyio
+    docstring-parser
+    httpx2
+    jiter
+    opentelemetry-api
+    pydantic
+    sniffio
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    aiohttp = [
+      aiohttp
+      httpx-aiohttp
+    ];
+    bedrock = [
+      boto3
+      botocore
+    ];
+    vertex = [ google-auth ] ++ google-auth.optional-dependencies.requests;
+  };
+
+  nativeCheckInputs = [
+    dirty-equals
+    http-snapshot
+    inline-snapshot
+    nest-asyncio
+    opentelemetry-sdk
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+    respx
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "anthropic" ];
+
+  disabledTests = [
+    # Test require network access
+    "test_copy_build_request"
+    # Tests try to launch bash and fail
+    "test_bash_session_persistence"
+    "test_bash_timeout"
+    "test_bash_sentinel_not_spoofable"
+    "test_bash_stdin_redirect"
+    "test_bash_session_closed_property"
+    "test_bash_outer_cancel_closes_subprocess_no_stale_state"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Hangs
+    # https://github.com/anthropics/anthropic-sdk-python/issues/1008
+    "test_get_platform"
+
+    # Fail in the sandbox:
+    #   AssertionError: Regex pattern did not match.
+    #     Expected regex: "outside the session's working directory and its other permitted directories"
+    #     Actual message: "path '/nix/var/nix/builds/nix-53257-3010075771/pytest-of-_nixbld1/pytest-0/popen-gw2/test_resolve_path_symlink_out_0/mount/leak': permission denied"
+    "test_resolve_path_absolute_inside_workdir"
+    "test_resolve_path_symlink_out_of_allowed_root_is_rejected"
+
+    # error while attempting to bind on address ('127.0.0.1', 0): [errno 1] operation not permitted
+    "test_async_dropped_stream"
+  ];
+
+  disabledTestPaths = [
+    # Test require network access
+    "tests/api_resources"
+    "tests/lib/test_bedrock.py"
+  ];
+
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
+  meta = {
+    description = "Anthropic's safety-first language model APIs";
+    homepage = "https://github.com/anthropics/anthropic-sdk-python";
+    changelog = "https://github.com/anthropics/anthropic-sdk-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.EpicEric ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b04f8a3202db..5c34845ec436 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1201,6 +1201,8 @@ self: super: with self; {
 
   anthropic = callPackage ../development/python-modules/anthropic { };
 
+  anthropic_1 = callPackage ../development/python-modules/anthropic_1 { };
+
   antlr4-python3-runtime = callPackage ../development/python-modules/antlr4-python3-runtime {
     inherit (pkgs) antlr4;
   };
