From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrome-devtools: init at 1.17.0
Date: Mon, 28 Dec 2026 04:04:41 +0000
Message-ID: <608342.patch.f4a406478401@nixpkgs.nixlore.dev>
In-Reply-To: <608342@nixpkgs.nixlore.dev>
References: <608342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608342/commits/f4a4064784013599a111f6d3387c479594a1f457
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 pkgs/by-name/ch/chrome-devtools/package.nix | 58 +++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ch/chrome-devtools/package.nix

diff --git a/pkgs/by-name/ch/chrome-devtools/package.nix b/pkgs/by-name/ch/chrome-devtools/package.nix
new file mode 100644
index 000000000000..b913dd68ba8c
--- /dev/null
+++ b/pkgs/by-name/ch/chrome-devtools/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  installAgentSkills,
+  nodejs,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chrome-devtools";
+  version = "1.17.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/chrome-devtools/-/chrome-devtools-${finalAttrs.version}.tgz";
+    hash = "sha256-xw3yupg6nLCvWvvk2HbSsMo8YXjkMrgqKfskWKLFTjs=";
+  };
+
+  sourceRoot = "package";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installAgentSkills
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/chrome-devtools
+    cp -r out package.json $out/lib/chrome-devtools/
+
+    for bin in chrome-devtools chrome-devtools-mcp; do
+      makeWrapper ${lib.getExe nodejs} $out/bin/$bin \
+        --add-flags "$out/lib/chrome-devtools/out/Default/gen/src/bin/$bin.js" \
+        --set CHROME_DEVTOOLS_MCP_NO_UPDATE_CHECKS 1
+    done
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Chrome DevTools CLI and MCP server for AI agents";
+    homepage = "https://github.com/ChromeDevTools/devtools-frontend/tree/main/for_agents";
+    changelog = "https://github.com/ChromeDevTools/devtools-frontend/blob/main/for_agents/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "chrome-devtools";
+    platforms = lib.platforms.unix;
+  };
+})
