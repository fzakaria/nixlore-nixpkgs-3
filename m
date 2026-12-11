From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-robocop: init at 9.5.1
Date: Fri, 11 Dec 2026 16:48:15 +0000
Message-ID: <600903.patch.876aa63aede5@nixpkgs.nixlore.dev>
In-Reply-To: <600903@nixpkgs.nixlore.dev>
References: <600903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600903/commits/876aa63aede5007c219c3cb6cc04842e975f602b
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robocop is the linter and formatter for Robot Framework. Since Robocop
6.0, it contains the Robotidy formatter as `robocop format`, and the
standalone robotframework-tidy is deprecated. This package gives users
a migration target before robotframework-tidy is removed.

The `mcp` extra is declared, but fastmcp is marked broken with mcp 2,
so the robocop-mcp program is removed from the output until fastmcp
works again.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ro/robotframework-robocop/package.nix     | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ro/robotframework-robocop/package.nix

diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
new file mode 100644
index 000000000000..2d2d07c894c4
--- /dev/null
+++ b/pkgs/by-name/ro/robotframework-robocop/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "robotframework-robocop";
+  version = "9.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MarketSquare";
+    repo = "robotframework-robocop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kBxwTmH+xoBpRkLs0aECcXHsO1XHYaKhFVW5vi8ooeE=";
+  };
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = with python3.pkgs; [
+    jinja2
+    msgpack
+    pathspec
+    platformdirs
+    rich
+    robotframework
+    tomli-w
+    typer
+    typing-extensions
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    mcp = [
+      fastmcp
+      pydantic
+    ];
+  };
+
+  # fastmcp is broken with mcp >= 2, so robocop-mcp fails on import.
+  # Restore robocop-mcp when fastmcp builds again.
+  postInstall = ''
+    rm $out/bin/robocop-mcp
+  '';
+
+  pythonImportsCheck = [ "robocop" ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enabledTestPaths = [ "tests" ];
+
+  meta = {
+    description = "Static code analysis tool (linter) and code formatter for Robot Framework";
+    homepage = "https://robocop.dev";
+    changelog = "https://github.com/MarketSquare/robotframework-robocop/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "robocop";
+  };
+})
