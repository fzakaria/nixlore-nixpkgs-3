From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agent-shell-py: init at 0.6.0
Date: Thu, 19 Nov 2026 17:31:04 +0000
Message-ID: <590529.patch.0a9f62784e8e@nixpkgs.nixlore.dev>
In-Reply-To: <590529@nixpkgs.nixlore.dev>
References: <590529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590529/commits/0a9f62784e8e43895630d792fb20e3b44e8c9720
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi:qwen-3.8-flash-next
Assisted-by: pi:opencode-go/deepseek-v4.1-flash
---
 .../python-modules/agent-shell-py/default.nix | 113 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/python-modules/agent-shell-py/default.nix

diff --git a/pkgs/development/python-modules/agent-shell-py/default.nix b/pkgs/development/python-modules/agent-shell-py/default.nix
new file mode 100644
index 000000000000..40c741b77692
--- /dev/null
+++ b/pkgs/development/python-modules/agent-shell-py/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pythonOlder,
+  coreutils,
+  procps,
+  runCommand,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  tmux,
+  util-linux,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "agent-shell-py";
+  version = "0.6.0";
+  pyproject = true;
+
+  # Upstream declares requires-python >=3.12, and nixpkgs does not enforce that
+  # metadata, so without this the attribute exists for 3.11 and a build is
+  # attempted there.
+  disabled = pythonOlder "3.12";
+
+  src = fetchPypi {
+    pname = "agent_shell_py";
+    inherit (finalAttrs) version;
+    hash = "sha256-h5+GFWfcMUz5o2YRtVLL0uiL855FJK5OhvhKs1/3jI4=";
+  };
+
+  # The sdist carries no .git and hatch-vcs resolves the version from git
+  # metadata, so the build hook has to be told which version this is.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  # No runtime dependencies, which upstream asserts with a dedicated check.
+  dependencies = [ ];
+
+  # The PID-namespace tests skip unless `unshare` and `pkill` are on PATH, which
+  # the build sandbox does not provide. Adding them makes those tests run.
+  # coreutils supplies `true`, which the immediate-exit test looks up on PATH.
+  nativeCheckInputs = [
+    coreutils
+    procps
+    pytest-asyncio
+    pytestCheckHook
+    tmux
+    util-linux
+  ];
+
+  disabledTestPaths = [
+    # Drives real CLI agents, needs credentials, and is excluded upstream too.
+    "tests/e2e"
+    # Architecture contracts: these shell out to `lint-imports` and assert the
+    # repository's own module layering against the source tree. import-linter
+    # and its grimp dependency are not packaged in nixpkgs.
+    "tests/integration/test_architecture.py"
+    # Spawns `python -m agent_shell.terminal_worker` with a filtered environment
+    # (desktop variables only), so the worker can only import this package from
+    # the interpreter's own site-packages. Covered by passthru.tests instead.
+    "tests/integration/test_terminal_window_execution_host.py"
+  ];
+
+  # The interactive-terminal tests spawn tmux, which wants a writable HOME.
+  preCheck = ''
+    export HOME="$TMPDIR"
+  '';
+
+  pythonImportsCheck = [ "agent_shell" ];
+
+  passthru.tests.terminal-window =
+    runCommand "agent-shell-py-terminal-window-tests"
+      {
+        nativeBuildInputs = [
+          (python.withPackages (ps: [
+            finalAttrs.finalPackage
+            ps.pytest
+            ps.pytest-asyncio
+          ]))
+          tmux
+        ];
+      }
+      ''
+        export HOME="$TMPDIR"
+        tar xzf ${finalAttrs.src}
+        cd agent_shell_py-${finalAttrs.version}
+
+        pytest tests/integration/test_terminal_window_execution_host.py -m "not e2e" -q
+        touch $out
+      '';
+
+  meta = {
+    description = "Lightweight abstraction for executing CLI coding agents headlessly";
+    homepage = "https://github.com/scottrbk/agent-shell";
+    changelog = "https://github.com/scottrbk/agent-shell/releases/tag/v${finalAttrs.version}";
+    # The library imports fcntl at module level and uses asyncio unix sockets, so
+    # it needs a POSIX platform. Only x86_64-linux has been built.
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ twstagg ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..fba3dc3b15e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -160,6 +160,8 @@ self: super: with self; {
 
   agent-py = callPackage ../development/python-modules/agent-py { };
 
+  agent-shell-py = callPackage ../development/python-modules/agent-shell-py { };
+
   agentic-threat-hunting-framework =
     callPackage ../development/python-modules/agentic-threat-hunting-framework
       { };
