From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanta-agent: init at 2.21.0
Date: Tue, 15 Dec 2026 15:25:05 +0000
Message-ID: <602811.patch.27d9d1e072e1@nixpkgs.nixlore.dev>
In-Reply-To: <602811@nixpkgs.nixlore.dev>
References: <602811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602811/commits/27d9d1e072e1cdf08163e512a29d6b8712d85689
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: NixOS/nixpkgs#327619
Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/by-name/va/vanta-agent/package.nix | 71 +++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/va/vanta-agent/package.nix

diff --git a/pkgs/by-name/va/vanta-agent/package.nix b/pkgs/by-name/va/vanta-agent/package.nix
new file mode 100644
index 000000000000..ceb727eec163
--- /dev/null
+++ b/pkgs/by-name/va/vanta-agent/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  versionCheckHook,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vanta-agent";
+  version = "2.21.0";
+
+  src = fetchurl {
+    url = "https://agent-downloads.vanta.com/targets/versions/${finalAttrs.version}/vanta-amd64.deb";
+    hash = "sha256-/9g+9ANR5wE0bkQOIL509oUKKm1LftE8OnBppGyAQdE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [ dpkg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share" "$out/bin"
+    cp -r var/vanta "$out/share/"
+    ln -s ../share/vanta/vanta-cli "$out/bin/vanta-cli"
+
+    runHook postInstall
+  '';
+
+  # The agent verifies its binaries and updates them in a writable copy under /var/vanta.
+  dontFixup = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-vanta-agent";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      jq
+    ];
+    text = ''
+      version=$(curl -fsSL https://agent-downloads.vanta.com/targets.json |
+        jq -er '.signed.targets["versions/latest/vanta-amd64.deb"].custom.version')
+      update-source-version vanta-agent "$version"
+    '';
+  });
+
+  meta = {
+    description = "Vanta Device Monitor compliance agent";
+    longDescription = ''
+      The package provides vanta-cli and the agent files in share/vanta.
+      Running the service requires a writable copy in /var/vanta, enrollment
+      configuration in /etc/vanta.conf and a compatible dynamic linker
+      for the bundled osqueryd (e.g. programs.nix-ld on NixOS).
+    '';
+    homepage = "https://www.vanta.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.repparw ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "vanta-cli";
+  };
+})
