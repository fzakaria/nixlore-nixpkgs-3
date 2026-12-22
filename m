From: "paya" <mail@paya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 07:30:45 +0000
Message-ID: <605890.patch.3018012b0581@nixpkgs.nixlore.dev>
In-Reply-To: <605890@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890/commits/3018012b0581247b245700272e2bb871d74c776a
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/di/dictator/package.nix | 96 ++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/di/dictator/package.nix

diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
new file mode 100644
index 000000000000..f634b422a038
--- /dev/null
+++ b/pkgs/by-name/di/dictator/package.nix
@@ -0,0 +1,96 @@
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
+  gnused,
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
+  # DictatorCommit in Info.plist: the upstream commit this build was made from.
+  # Upstream has no tags or releases. Kept in sync by the update script.
+  passthru.commit = "9a2a5804d";
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "dictator-update-script";
+    runtimeInputs = [
+      curl
+      cacert
+      gnused
+      undmg
+      re-plistbuddy
+      common-updater-scripts
+    ];
+    text = ''
+      tmp=$(mktemp -d)
+      trap 'rm -rf "$tmp"' EXIT
+      curl -fsSL https://osx.telegram.org/updates/Dictator.dmg -o "$tmp/Dictator.dmg"
+      (cd "$tmp" && undmg Dictator.dmg)
+      plist="$tmp/Dictator.app/Contents/Info.plist"
+      version=$(PlistBuddy -c "Print :CFBundleVersion" "$plist")
+      commit=$(PlistBuddy -c "Print :DictatorCommit" "$plist")
+      update-source-version dictator "$version"
+      sed -i "s/passthru\.commit = \"[^\"]*\"/passthru.commit = \"$commit\"/" pkgs/by-name/di/dictator/package.nix
+    '';
+  });
+
+  meta = {
+    description = "AI agent for Telegram for macOS that runs in an isolated Linux VM";
+    homepage = "https://github.com/TelegramMessenger/Dictator";
+    changelog = "https://github.com/TelegramMessenger/Dictator/commits/${finalAttrs.passthru.commit}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ payaops ];
+    mainProgram = "dictator";
+    platforms = [ "aarch64-darwin" ];
+  };
+})
