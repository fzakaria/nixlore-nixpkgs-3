From: "paya" <mail@paya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 07:30:45 +0000
Message-ID: <605890.patch.85c922ab63aa@nixpkgs.nixlore.dev>
In-Reply-To: <605890@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890/commits/85c922ab63aabf95ab25928b71c7faf43bfa5325
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/di/dictator/package.nix | 86 ++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/di/dictator/package.nix

diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
new file mode 100644
index 000000000000..6ecdc96a7da9
--- /dev/null
+++ b/pkgs/by-name/di/dictator/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+
+  # Install check: compares the version with the app's Info.plist
+  versionCheckHook,
+  writeShellScript,
+  re-plistbuddy,
+
+  # Only used by passthru.updateScript
+  writeShellApplication,
+  curl,
+  cacert,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dictator";
+  # CFBundleVersion; the marketing version stays at "1.0" between builds
+  version = "5055";
+
+  src = fetchurl {
+    url = "https://osx.telegram.org/updates/Dictator-${finalAttrs.version}.dmg";
+    hash = "sha256-0Kc94WXQlLdsGVPaxzkGlDnaXi9rVdWmoCqtJHV9HOc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    cp -R Dictator.app $out/Applications
+    ln -s $out/Applications/Dictator.app/Contents/Helpers/dictator $out/bin/dictator
+
+    runHook postInstall
+  '';
+
+  # Modifying the bundle would invalidate its signature, which Telegram checks
+  dontFixup = true;
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = writeShellScript "version-check" ''
+    ${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Print :CFBundleVersion" "$1"
+  '';
+  versionCheckProgramArg = [ "${placeholder "out"}/Applications/Dictator.app/Contents/Info.plist" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "dictator-update-script";
+    runtimeInputs = [
+      curl
+      cacert
+      undmg
+      re-plistbuddy
+      common-updater-scripts
+    ];
+    text = ''
+      tmp=$(mktemp -d)
+      trap 'rm -rf "$tmp"' EXIT
+      curl -fsSL https://osx.telegram.org/updates/Dictator.dmg -o "$tmp/Dictator.dmg"
+      (cd "$tmp" && undmg Dictator.dmg)
+      version=$(PlistBuddy -c "Print :CFBundleVersion" "$tmp/Dictator.app/Contents/Info.plist")
+      update-source-version dictator "$version"
+    '';
+  });
+
+  meta = {
+    description = "AI agent for Telegram for macOS that runs in an isolated Linux VM";
+    homepage = "https://github.com/TelegramMessenger/Dictator";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ payaops ];
+    mainProgram = "dictator";
+    platforms = [ "aarch64-darwin" ];
+  };
+})
