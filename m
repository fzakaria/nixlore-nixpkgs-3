From: "Breno Livio" <brenoslivio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webin-cli: init at 11.0.0
Date: Thu, 24 Dec 2026 06:15:45 +0000
Message-ID: <606796.patch.b524264cd7bc@nixpkgs.nixlore.dev>
In-Reply-To: <606796@nixpkgs.nixlore.dev>
References: <606796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606796/commits/b524264cd7bc3dc93f39e3b032065fc250fd1fbe
X-GitHub-Login: brenoslivio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webin-cli/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/we/webin-cli/package.nix

diff --git a/pkgs/by-name/we/webin-cli/package.nix b/pkgs/by-name/we/webin-cli/package.nix
new file mode 100644
index 000000000000..459725dc8f2d
--- /dev/null
+++ b/pkgs/by-name/we/webin-cli/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  jre_headless,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "webin-cli";
+  version = "11.0.0";
+
+  # Pin the release JAR because upstream's Gradle build uses dynamic dependency
+  # versions and expects a GitLab token for EBI's Maven registry.
+  src = fetchurl {
+    url = "https://github.com/enasequence/webin-cli/releases/download/${finalAttrs.version}/webin-cli-${finalAttrs.version}.jar";
+    hash = "sha256-IgLNds2imcBe6DGBHCEMV08v5/U7KKKCT/LDUyrqSLg=";
+  };
+
+  # Keep the JAR intact so Spring Boot can load its bundled dependencies.
+  dontUnpack = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Webin-CLI requires Java 17 or newer. Wrap the headless runtime so the
+  # launcher works independently of the Java version on the user's PATH.
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "$src" "$out/share/java/webin-cli.jar"
+
+    makeWrapper ${lib.getExe jre_headless} "$out/bin/webin-cli" \
+      --add-flags "-jar $out/share/java/webin-cli.jar"
+
+    runHook postInstall
+  '';
+
+  # Check the installed launcher offline without needing ENA credentials.
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for validating and submitting data to the European Nucleotide Archive";
+    homepage = "https://github.com/enasequence/webin-cli";
+    changelog = "https://github.com/enasequence/webin-cli/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = [ lib.maintainers.brenoslivio ];
+    mainProgram = "webin-cli";
+    platforms = jre_headless.meta.platforms;
+  };
+})
