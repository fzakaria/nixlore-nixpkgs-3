From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] verapdf: clean up packaging
Date: Wed, 30 Dec 2026 15:14:32 +0000
Message-ID: <609468.patch.9f249dcecf95@nixpkgs.nixlore.dev>
In-Reply-To: <609468@nixpkgs.nixlore.dev>
References: <609468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609468/commits/9f249dcecf951e7d1526ddd59f4e43c15d3faaaf
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verapdf/package.nix | 67 +++++++++++++----------------
 1 file changed, 31 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 5d2dc40cb71e..660a01a2401d 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -7,31 +7,36 @@
   makeDesktopItem,
   copyDesktopItems,
   jre,
+  jre_headless,
   versionCheckHook,
   withCli ? true,
   withGui ? false,
 }:
-maven.buildMavenPackage rec {
+let
+  # The full JRE pulls in GTK and X11, which only the GUI needs.
+  runtimeJre = if withGui then jre else jre_headless;
+in
+assert lib.assertMsg (
+  withCli || withGui
+) "verapdf: at least one of withCli and withGui must be enabled";
+maven.buildMavenPackage (finalAttrs: {
   pname = "verapdf" + lib.optionalString (withGui && !withCli) "-gui";
   version = "1.30.4";
-  __structuredAttrs = true;
 
-  mvnParameters =
-    "-pl '!installer' -Dverapdf.timestamp=1980-01-01T00:00:02Z -Dproject.build.outputTimestamp=1980-01-01T00:00:02Z "
-    +
-      # By default, veraPDF uses version ranges for some components.
-      # These versions are pinned to the package version in order to avoid
-      # non-reproducibility of the maven dependencies.
-      lib.concatMapStringsSep " " (id: "-Dverapdf.${id}.version=${version}") [
-        "library"
-        "pdfbox.validation"
-        "validation"
-      ];
+  mvnParameters = lib.escapeShellArgs [
+    "--projects=!installer"
+    # Pin the version ranges used by upstream to keep the dependencies reproducible
+    "-Dverapdf.library.version=${finalAttrs.version}"
+    "-Dverapdf.validation.version=${finalAttrs.version}"
+    # Fix timestamps
+    "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
+    "-Dverapdf.timestamp=1980-01-01 00:00"
+  ];
 
   src = fetchFromGitHub {
     owner = "veraPDF";
     repo = "veraPDF-apps";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-khNdy1hgxLH4Onehb0YBBk1hW5vLdkGuBLu7A7ZowCI=";
   };
 
@@ -39,8 +44,6 @@ maven.buildMavenPackage rec {
 
   mvnHash = "sha256-GbqpRNb5ufuP9x1MBte/J3yf818QYN/+q7yCfA7Ax9U=";
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     makeWrapper
     stripJavaArchivesHook
@@ -50,26 +53,26 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share
   ''
   + lib.optionalString withCli ''
-    install -Dm644 cli/target/cli-${lib.versions.majorMinor version}.0.jar $out/share/verapdf.jar
-    makeWrapper ${lib.getExe jre} $out/bin/verapdf --add-flags "-jar $out/share/verapdf.jar"
+    install -Dm644 cli/target/cli-*.jar $out/share/verapdf.jar
+    makeWrapper ${lib.getExe runtimeJre} $out/bin/verapdf --add-flags "-jar $out/share/verapdf.jar"
   ''
   + lib.optionalString withGui ''
-    install -Dm644 gui/target/gui-${lib.versions.majorMinor version}.0.jar $out/share/verapdf-gui.jar
-    makeWrapper ${lib.getExe jre} $out/bin/verapdf-gui --add-flags "-jar $out/share/verapdf-gui.jar"
+    install -Dm644 gui/target/gui-*.jar $out/share/verapdf-gui.jar
+    makeWrapper ${lib.getExe runtimeJre} $out/bin/verapdf-gui --add-flags "-jar $out/share/verapdf-gui.jar"
 
     install -Dm644 gui/src/main/resources/org/verapdf/gui/images/icon.png $out/share/icons/hicolor/256x256/apps/verapdf.png
   ''
   + ''
+
     runHook postInstall
   '';
 
   desktopItems = lib.optionals withGui [
     (makeDesktopItem {
       name = "veraPDF";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       desktopName = "veraPDF";
       genericName = "PDF/A Conformance Checker";
       exec = "verapdf-gui";
@@ -86,18 +89,15 @@ maven.buildMavenPackage rec {
   # GUI has no --version flag
   doInstallCheck = withCli;
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  versionCheckProgram = "${placeholder "out"}/bin/verapdf";
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
+  # Upstream only reports the minor version, e.g. 1.30.0 for 1.30.4
   preVersionCheck = ''
-    version=${lib.versions.majorMinor version}.0
+    version=${lib.versions.majorMinor finalAttrs.version}.0
   '';
 
   meta = {
-    changelog = "https://github.com/veraPDF/veraPDF-library/blob/${src.tag}/RELEASENOTES.md";
+    changelog = "https://github.com/veraPDF/veraPDF-library/blob/${finalAttrs.src.tag}/RELEASENOTES.md";
     description = "Command line and GUI industry supported PDF/A and PDF/UA Validation";
     homepage = "https://github.com/veraPDF/veraPDF-apps";
     license = lib.licenses.OR [
@@ -108,11 +108,6 @@ maven.buildMavenPackage rec {
       lib.maintainers.mohe2015
       lib.maintainers.kilianar
     ];
-  }
-  // lib.optionalAttrs (withCli && !withGui) {
-    mainProgram = "verapdf";
-  }
-  // lib.optionalAttrs (withGui && !withCli) {
-    mainProgram = "verapdf-gui";
+    mainProgram = if withCli then "verapdf" else "verapdf-gui";
   };
-}
+})
