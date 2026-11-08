From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode-browse: init at 0.1.5
Date: Sun, 08 Nov 2026 20:40:41 +0000
Message-ID: <585097.patch.d928d9c94ca0@nixpkgs.nixlore.dev>
In-Reply-To: <585097@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097/commits/d928d9c94ca04cf46c6fa5302f107fadb9064cfa
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108204041.gvPtdtnJqxhNYTDx6Ut83FtLjnxnj3eWHwqP_b4joe4@z>

Package upstream's platform-specific Rust binaries for Linux and Darwin
without requiring Node.js at runtime. Patch native dependencies on Linux,
disable the upstream self-updater, and verify the CLI version and MCP
initialization during the install check.

Assisted-by: ChatGPT (GPT-6)
Assisted-by: GLM 5.3 Flash (Z.ai)
Assisted-by: DeepSeek V4.1 Flash (OpenCode)
---
 pkgs/by-name/op/opencode-browse/package.nix | 93 +++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/op/opencode-browse/package.nix

diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
new file mode 100644
index 000000000000..7e68f0fb3aee
--- /dev/null
+++ b/pkgs/by-name/op/opencode-browse/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  jq,
+  coreutils,
+}:
+
+let
+  # The Rust CLI is published as one native npm package per platform.
+  # The @opencode/browse npm package is now only a Node.js launcher.
+  targets = {
+    x86_64-linux = {
+      name = "linux-x64";
+      hash = "sha512-4C5eUD1WkeozFRTsnSWRCzeMHbVs3FOp2QEI5+/yqJSFy00Sc+E7YvC01lSnEEmdWy85AMUCsrqqwNAFJTGa1A==";
+    };
+    aarch64-linux = {
+      name = "linux-arm64";
+      hash = "sha512-EEOo0Sk4jDtifLW40CHjMiGlRgOW/SSNXtqUnomppXUqIVGDmlXRzPkQrm/26t0lwZOUdSkxro0yAML80Tw9nA==";
+    };
+    x86_64-darwin = {
+      name = "darwin-x64";
+      hash = "sha512-ZjWAlCYzHdaMntuZeOZbKW9XEZ8sWxvpmeNzc5s5aTIEG6t2VNDmlHrER7oCg2Z+8kzLTOS29qkNhWNnsU+pbQ==";
+    };
+    aarch64-darwin = {
+      name = "darwin-arm64";
+      hash = "sha512-c3jdW5KyvTkfLPThVxowNaHydLd8asiUvb85sSvfSrLRaBpECFrpNO+OICUZnebsHc/hDX9rXZ2DahkYN5+dKA==";
+    };
+  };
+  target = targets.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencode-browse";
+  version = "0.1.5";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/@opencode/browse-${target.name}/-/browse-${target.name}-${finalAttrs.version}.tgz";
+    inherit (target) hash;
+  };
+
+  sourceRoot = "package";
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    jq
+    coreutils
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/browse "$out/bin/browse"
+    runHook postInstall
+  '';
+
+  # Nix owns updates; do not let the upstream updater replace this binary.
+  postFixup = ''
+    wrapProgram "$out/bin/browse" --set OPENCODE_BROWSER_AUTO_UPDATE off
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    test "$("$out/bin/browse" --version)" = "${finalAttrs.version}"
+    status=0
+    printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"nixpkgs","version":"1"}}}' \
+      | timeout 15 "$out/bin/browse" mcp > "$TMPDIR/initialize.json" || status=$?
+    test "$status" -eq 0 || test "$status" -eq 130
+    jq -se 'any(.[]; .id == 1 and .result.serverInfo.name == "browse" and .result.serverInfo.version == "${finalAttrs.version}")' \
+      "$TMPDIR/initialize.json"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "MCP server and CLI for automating a signed-in Chromium browser";
+    homepage = "https://github.com/anomalyco/browse";
+    changelog = "https://github.com/anomalyco/browse/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ repparw ];
+    mainProgram = "browse";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = builtins.attrNames targets;
+  };
+})
