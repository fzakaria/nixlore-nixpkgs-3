From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backlog-md: init at 2.0.0
Date: Sat, 19 Dec 2026 17:55:40 +0000
Message-ID: <604743.patch.ef9ea592c536@nixpkgs.nixlore.dev>
In-Reply-To: <604743@nixpkgs.nixlore.dev>
References: <604743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604743/commits/ef9ea592c536934198e08da8d1b8969c7a77ca32
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.8.0 (deepseek-v4.1-flash)
---
 pkgs/by-name/ba/backlog-md/package.nix | 72 ++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ba/backlog-md/package.nix

diff --git a/pkgs/by-name/ba/backlog-md/package.nix b/pkgs/by-name/ba/backlog-md/package.nix
new file mode 100644
index 000000000000..8c8ac89b6737
--- /dev/null
+++ b/pkgs/by-name/ba/backlog-md/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  glibc,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+# Upstream publishes the CLI as a prebuilt single-file Bun binary in the
+# platform-specific npm package; the generic npm package is only a Node
+# launcher that resolves it. Building from source would need Bun and the full
+# dependency tree that the binary already bundles. The binary links only
+# glibc, so autoPatchelf makes it runnable on NixOS.
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "backlog-md";
+  version = "2.0.0";
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://registry.npmjs.org/backlog.md-linux-x64/-/backlog.md-linux-x64-${finalAttrs.version}.tgz";
+        hash = "sha256-2uWdc3AD3UNR+2/ZEsMBzEaWbPfQRx5k2xSBrYFWUHM=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://registry.npmjs.org/backlog.md-linux-arm64/-/backlog.md-linux-arm64-${finalAttrs.version}.tgz";
+        hash = "sha256-erf9dPT+zyHwox3bxOO9B/ZYM+2Q19Gy49sDtS4YNNI=";
+      };
+    }
+    .${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  sourceRoot = "package";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ glibc ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 backlog "$out/bin/backlog"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  meta = with lib; {
+    description = "Markdown-native task manager and kanban board for humans and AI agents";
+    homepage = "https://github.com/MrLesk/Backlog.md";
+    changelog = "https://github.com/MrLesk/Backlog.md/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    mainProgram = "backlog";
+    maintainers = with maintainers; [ koral ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+})
