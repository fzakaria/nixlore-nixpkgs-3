From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] oneuptime-kubernetes-cost-agent: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:38 +0000
Message-ID: <561283.patch.9172407bc8c0@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/9172407bc8c03548f2a9b96edaef082904dc69c4
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix

diff --git a/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix b/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix
new file mode 100644
index 000000000000..0548f5888395
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix
@@ -0,0 +1,65 @@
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
+  pname = "oneuptime-kubernetes-cost-agent";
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
+  sourceRoot = "${finalAttrs.src.name}/agents/KubernetesCostAgent";
+
+  # Keep tsc from compiling the tests into build/dist, as upstream's image does
+  postPatch = ''
+    rm -r Tests
+  '';
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-k9zOPvl6+s9WAakvzaAVsfL1mM5B0NRZmGGCXRe/eak=";
+
+  npmBuildScript = "compile";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase =
+    let
+      libDir = "$out/lib/oneuptime-kubernetes-cost-agent";
+    in
+    ''
+      runHook preInstall
+
+      install -d ${libDir}
+      cp -a build/dist ${libDir}/
+
+      makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-kubernetes-cost-agent \
+        --add-flags ${libDir}/dist/Index.js
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that reports Kubernetes workload cost allocations to OneUptime";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-kubernetes-cost-agent";
+    platforms = lib.platforms.linux;
+  };
+})
