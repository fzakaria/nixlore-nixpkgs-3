From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimi-code: init at 2.4.0
Date: Wed, 26 Aug 2026 06:09:28 +0000
Message-ID: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
In-Reply-To: <556629@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629/commits/4f1f9ae7a8c39d5a8e0dc8f6ca2a800fc9ac7585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ki/kimi-code/package.nix | 108 ++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ki/kimi-code/package.nix

diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
new file mode 100644
index 000000000000..6d3fe060162f
--- /dev/null
+++ b/pkgs/by-name/ki/kimi-code/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenvNoCC,
+  fd,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs-slim,
+  pnpm_10,
+  pnpmConfigHook,
+  ripgrep,
+  versionCheckHook,
+}:
+
+let
+  pnpm = pnpm_10;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kimi-code";
+  version = "2.4.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "MoonshotAI";
+    repo = "kimi-code";
+    tag = "@moonshot-ai/kimi-code@${finalAttrs.version}";
+    hash = "sha256-7fH8989P9dqRmcgPHpuxSsHJk8L2YiwbGmbUrJhdg/Y=";
+  };
+
+  nativeBuildInputs = [
+    nodejs-slim
+    pnpm
+    pnpmConfigHook
+    makeBinaryWrapper
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-y/uS6e7OdqH3UUqxZXbexxewI1JqbT20P5czcHL6J5Q=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter @moonshot-ai/kimi-code build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # The bundle leaves its runtime dependencies (chokidar, qrcode and ws)
+    # external, so ship them in a production-only node_modules next to it.
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm --filter=@moonshot-ai/kimi-code --offline --prod --no-optional --ignore-scripts \
+      deploy "$TMPDIR/kimi-code"
+
+    mkdir --parents "$out/lib/kimi-code"
+    cp --recursive \
+      apps/kimi-code/{dist*,package.json} "$TMPDIR/kimi-code/node_modules" \
+      "$out/lib/kimi-code"
+    makeWrapper ${lib.getExe nodejs-slim} \
+      "$out/bin/${finalAttrs.meta.mainProgram}" \
+      --add-flags "$out/lib/kimi-code/dist/main.mjs" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          fd
+          ripgrep
+        ]
+      } \
+      --set KIMI_CODE_NO_AUTO_UPDATE 1
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "@moonshot-ai/kimi-code@(.*)"
+    ];
+  };
+
+  meta = {
+    description = "AI coding agent that runs in your terminal";
+    longDescription = ''
+      Kimi Code CLI is an AI coding agent that runs in your terminal.
+      It can read and edit code, run shell commands, search files,
+      fetch web pages, and choose the next step based on the feedback
+      it receives.  It works out of the box with Moonshot AI's Kimi
+      models and can also be configured to use other compatible
+      providers.
+    '';
+    homepage = "https://www.kimi.com/code";
+    changelog = "https://github.com/MoonshotAI/kimi-code/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "kimi";
+    inherit (nodejs-slim.meta) platforms;
+  };
+})
