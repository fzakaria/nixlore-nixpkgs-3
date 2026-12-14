From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strata-cli: init at 0.2.31
Date: Mon, 14 Dec 2026 13:39:18 +0000
Message-ID: <602326.patch.f2771bfa8010@nixpkgs.nixlore.dev>
In-Reply-To: <602326@nixpkgs.nixlore.dev>
References: <602326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602326/commits/f2771bfa8010d470d35935e331bf6cc0ec6f81ee
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strata-cli/package.nix | 104 +++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/st/strata-cli/package.nix

diff --git a/pkgs/by-name/st/strata-cli/package.nix b/pkgs/by-name/st/strata-cli/package.nix
new file mode 100644
index 000000000000..84699c2644d8
--- /dev/null
+++ b/pkgs/by-name/st/strata-cli/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "strata-cli";
+  version = "0.2.31";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Niko1221";
+    repo = "Strata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9XWH0Hj7WRucXzm3M3JuyCMvqMCgtbUNTCkvkLPzrWY=";
+  };
+
+  dependencies = with python3Packages; [
+    jinja2
+    numpy
+    pillow
+    psutil
+    pyyaml
+    regex
+    requests
+    textual
+    tqdm
+    truststore
+    zstandard
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapPythonPrograms = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    app="$out/${python3Packages.python.sitePackages}"
+    mkdir -p "$app"/{bench/prompts,docs,metal,third_party}
+
+    cp -r terminal/{strata.py,setup.py,strata_cli,strata_control,serve,data,ref,tools} "$app/"
+    install -Dm644 -t "$app" terminal/requirements.txt terminal/requirements-monitor.txt
+    cp -r terminal/bench/prompts/standard-v1 "$app/bench/prompts/"
+    cp docs/{MANAGEMENT_PROTOCOL.md,TERMINAL_LAUNCH.md} "$app/docs/"
+    cp -r engine/metal/tools "$app/metal/"
+    cp -r engine/third_party/strata-gguf-py "$app/third_party/"
+    install -Dm644 LICENSE "$out/share/doc/strata-cli/LICENSE"
+
+    sed -n 's/^project(strata VERSION \([0-9.]*\).*/\1/p' engine/CMakeLists.txt > "$app/VERSION"
+    test -s "$app/VERSION"
+
+    makeWrapper ${
+      python3Packages.python.withPackages (_: finalAttrs.passthru.dependencies)
+    }/bin/python3 "$out/bin/strata" \
+      --add-flags "$app/strata.py" \
+      --set PYTHONNOUSERSITE 1 \
+      --set STRATA_NO_HANDOVER 1
+
+    runHook postInstall
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytest-xdist
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enabledTestPaths = [
+    "terminal/tests/terminal/test_runtime.py"
+    "terminal/tests/terminal/test_tuiqa_version.py"
+  ];
+
+  pythonImportsCheck = [
+    "strata_cli"
+    "strata_cli.cli"
+    "strata_cli.launch.app"
+    "strata_control"
+    "serve.server"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal client for running local AI models with Strata";
+    homepage = "https://github.com/Niko1221/Strata";
+    changelog = "https://github.com/Niko1221/Strata/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "strata";
+    platforms = lib.platforms.linux;
+  };
+})
