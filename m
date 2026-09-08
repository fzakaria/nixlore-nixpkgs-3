From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] oneuptime-kubernetes-log-tailer: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:37 +0000
Message-ID: <561283.patch.c3b45523c4f2@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/c3b45523c4f2fd422f73c302b99074c244dfde94
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix

diff --git a/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix b/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix
new file mode 100644
index 000000000000..bd49c653ee86
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  nodejs_26,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-kubernetes-log-tailer";
+  version = "18.7.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-gqjUg10qR8oEMPdtTlbCnl1nY56aNYto5l0kALdFWL8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/agents/KubernetesLogTailer";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-gAr+idBnMq9LLzaxs78zmY/n03sDon00XpuV8NHrQi4=";
+
+  npmBuildScript = "compile";
+
+  # Prevent inclusion of dev deps since we override installPhase
+  npmFlags = [ "--omit=dev" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase =
+    let
+      libDir = "$out/lib/oneuptime-kubernetes-log-tailer";
+    in
+    ''
+      runHook preInstall
+
+      install -d ${libDir}
+      cp -a build/dist node_modules ${libDir}/
+
+      makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-kubernetes-log-tailer \
+        --add-flags ${libDir}/dist/Index.js
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that forwards Kubernetes pod logs to OneUptime via OTLP";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-kubernetes-log-tailer";
+    platforms = lib.platforms.linux;
+  };
+})
