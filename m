From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lume: init at 0.11.0
Date: Mon, 14 Dec 2026 15:37:35 +0000
Message-ID: <602366.patch.793c14be6230@nixpkgs.nixlore.dev>
In-Reply-To: <602366@nixpkgs.nixlore.dev>
References: <602366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602366/commits/793c14be623064dbf7d672754d66c0a74cd6035c
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Opus 5.5)
---
 pkgs/by-name/lu/lume/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/lu/lume/package.nix

diff --git a/pkgs/by-name/lu/lume/package.nix b/pkgs/by-name/lu/lume/package.nix
new file mode 100644
index 000000000000..85a04c2c10c9
--- /dev/null
+++ b/pkgs/by-name/lu/lume/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lume";
+  version = "0.11.0";
+
+  src = fetchurl {
+    url = "https://github.com/trycua/cua/releases/download/lume-v${finalAttrs.version}/lume-${finalAttrs.version}-darwin-arm64.tar.gz";
+    hash = "sha256-v8l89KWFtpJnR/1P1uT8enhDeFWm/XGAvxBR7I2kXZE=";
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The `com.apple.vm.networking` entitlement is only valid with upstream's
+  # signature and provisioning profile, so the bundle must stay untouched
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Lume is a CLI that's only bundled for its provisioning profile, so install
+    # it to `share/lume` like upstream's `.pkg` (`/usr/local/share/lume/lume.app`)
+    # instead of `Applications`, which would put it in Spotlight
+    mkdir -p $out/share/lume
+    cp -R lume.app $out/share/lume/
+
+    # Stop `lume update --apply` from reinstalling Lume outside of Nix
+    makeWrapper $out/share/lume/lume.app/Contents/MacOS/lume $out/bin/lume \
+      --set-default LUME_UPDATE_CHECK 0
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=lume-v(.*)" ];
+  };
+
+  meta = {
+    description = "Create and run macOS and Linux VMs on Apple silicon from the CLI, a local HTTP API or MCP";
+    homepage = "https://cua.ai/docs/lume";
+    changelog = "https://github.com/trycua/cua/blob/lume-v${finalAttrs.version}/libs/lume/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "lume";
+    maintainers = with lib.maintainers; [ Enzime ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
