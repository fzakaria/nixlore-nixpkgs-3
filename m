From: "justin" <justin@randoneering.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neon-cli: init at 9.22.2
Date: Sat, 15 Aug 2026 22:27:54 +0000
Message-ID: <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
In-Reply-To: <553137@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137/commits/404983d22bccd35301fc112c562a2ec7841ac35d
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-astra)
Assisted-by: Pi (claude-opus-5-5)
Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/ne/neon-cli/package.nix | 102 +++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/ne/neon-cli/package.nix

diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
new file mode 100644
index 000000000000..0d051272fe9f
--- /dev/null
+++ b/pkgs/by-name/ne/neon-cli/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neon-cli";
+  version = "9.22.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "neon-pkgs";
+    tag = "neon@${finalAttrs.version}";
+    hash = "sha256-ZFvh9pjo4yYBDpBGea3fmjqn11OLQ+007MYK714AhtU=";
+  };
+
+  pnpmWorkspaces = [ "neon..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-KKL+vtJOaFfZhV+KGXlVjh1e0BHqxrScxEwNIRdKoco=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+    makeBinaryWrapper
+  ];
+
+  # tsdown keeps glob entries in tinyglobby's unstable order, which reorders
+  # imports between builds. https://github.com/rolldown/tsdown/issues/1134
+  preBuild = ''
+    substituteInPlace node_modules/.pnpm/tsdown@*/node_modules/tsdown/dist/src-*.mjs \
+      --replace-fail "})).map((file) => path.resolve(cwd, file));" \
+        "})).sort().map((file) => path.resolve(cwd, file));"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm --filter "neon..." build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm --filter neon --prod deploy $out/lib/neon
+    # Type declarations of the workspace packages list union members in a
+    # different order on each build, and the CLI never reads them at runtime.
+    find $out/lib/neon/node_modules/.pnpm/@neon+*@file+* \
+      \( -name '*.d.ts' -o -name '*.d.ts.map' \) -delete
+    makeWrapper ${lib.getExe nodejs} $out/bin/neon \
+      --add-flags $out/lib/neon/dist/cli.js
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^neon@(.*)$" ];
+  };
+
+  meta = {
+    description = "CLI tool for Neon, the cloud backend primitives built around Lakebase Postgres";
+    homepage = "https://github.com/neondatabase/neon-pkgs";
+    changelog = "https://github.com/neondatabase/neon-pkgs/blob/neon@${finalAttrs.version}/packages/cli/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "neon";
+    # Built from source; npm supplies prebuilt esbuild, rollup and keyring binaries.
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = [ lib.maintainers.randoneering ];
+    platforms = lib.platforms.unix;
+  };
+})
