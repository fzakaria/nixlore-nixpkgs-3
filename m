From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre-bin: init at 9.21.0
Date: Tue, 08 Dec 2026 09:32:07 +0000
Message-ID: <599133.patch.3ac1071d10d8@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133/commits/3ac1071d10d89c52b48b847168c6754f4c34a08c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* source builds on non-linux platforms not directly supported in
  upstream [1]. So the next best alternative is to leverage packaged
  .dmg which can be used with both nix run ... and nix-darwin
* init separate prebuilt binary package for darwin at request of calibre
  maintainer
* changelog: https://github.com/kovidgoyal/calibre/releases/tag/v9.21.0
  https://calibre-ebook.com/whats-new

Related to:
  [1] https://github.com/kovidgoyal/calibre/blob/639952c2f04404d03fed9fcaa98a34a44c1ef09c/setup/install.py#L138-L140
  https://github.com/NixOS/nixpkgs/pull/599133#issuecomment-7542457236
---
 pkgs/by-name/ca/calibre-bin/package.nix | 80 +++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ca/calibre-bin/package.nix

diff --git a/pkgs/by-name/ca/calibre-bin/package.nix b/pkgs/by-name/ca/calibre-bin/package.nix
new file mode 100644
index 000000000000..0541bdfc98ea
--- /dev/null
+++ b/pkgs/by-name/ca/calibre-bin/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+
+  _7zz,
+  calibre,
+
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "calibre-bin";
+  version = "9.21.0";
+
+  src = fetchurl {
+    url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.dmg";
+    hash = "sha256-Q+XzmRqIAK05BGO0ecMWIzTRzLiVrpJ2/pLS8rcVxZ4=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r calibre.app $out/Applications
+
+    makeWrapper "$out/Applications/calibre.app/Contents/MacOS/calibre" $out/bin/calibre
+    makeWrapper "$out/Applications/calibre.app/Contents/MacOS/ebook-convert" $out/bin/ebook-convert
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  preVersionCheck = ''
+    export CALIBRE_CONFIG_DIRECTORY=$HOME/calibre
+    mkdir -p $CALIBRE_CONFIG_DIRECTORY
+  '';
+
+  versionCheckKeepEnvironment = [
+    "HOME"
+    "CALIBRE_CONFIG_DIRECTORY"
+  ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/ebook-convert";
+
+  meta = {
+    inherit (calibre.meta)
+      homepage
+      description
+      mainProgram
+      longDescription
+      changelog
+      ;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      debtquity
+      sempiternal-aurora
+    ];
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+    ];
+    platforms = lib.platforms.darwin;
+  };
+})
