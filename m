From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cyberchef: build from source
Date: Sun, 27 Dec 2026 16:19:38 +0000
Message-ID: <608121.patch.e8566d8e73f2@nixpkgs.nixlore.dev>
In-Reply-To: <608121@nixpkgs.nixlore.dev>
References: <608121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608121/commits/e8566d8e73f28d0ee06e08e6ff7267c04cda5228
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cy/cyberchef/package.nix | 111 +++++++++++++++++---------
 1 file changed, 74 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index ecba96cf49f3..445d078f246e 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -1,63 +1,100 @@
 {
   lib,
-  fetchzip,
-  fetchurl,
-  stdenv,
+  buildNpmPackage,
+  copyDesktopItems,
+  fetchFromGitHub,
   makeDesktopItem,
+  nodejs_24,
 }:
 
-let
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/gchq/CyberChef/c57556f49f723863b9be15668fd240672cd15b09/src/web/static/images/cyberchef-512x512.png";
-    hash = "sha256-Lg9JbVHhdILdrRtxYFWSv9HNJUx98JOaTbs+IbS1eO0=";
-  };
-  desktopItem = (
-    makeDesktopItem {
-      name = "cyberchef";
-      desktopName = "Cyberchef";
-      exec = "cyberchef";
-      icon = "cyberchef";
-      comment = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
-      categories = [ "Development" ];
-    }
-  );
-  version = "11.2.0";
-  commit = "d358d82cbcb269d764a2deb598a37043bd054f45";
-in
-stdenv.mkDerivation {
+buildNpmPackage (finalAttrs: {
   pname = "cyberchef";
-  inherit version;
+  version = "11.2.0";
 
-  src = fetchzip {
-    url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_${commit}.zip";
-    hash = "sha256-3DXIrxCefiEYqZOPs8pO5jWdHFj7cPGgrwZcwE4ESPg=";
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "gchq";
+    repo = "CyberChef";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T7V+DifT1gwWCQ3JOrXDefFlcewvLHXB6tpElY5xuo4=";
   };
 
+  npmDepsHash = "sha256-9F+lCrLocgo8Y2QoHtH/46Ec89WzGrLyEHBBe3pDxP4=";
+
+  # package.json requires node >=24 <25
+  nodejs = nodejs_24;
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  # Only used by the browser tests
+  env.CHROMEDRIVER_SKIP_DOWNLOAD = "true";
+
+  # The build embeds the current time, use the release date instead
+  postPatch = ''
+    substituteInPlace Gruntfile.js \
+      --replace-fail 'grunt.template.today(' \
+        'grunt.template.date(new Date(process.env.SOURCE_DATE_EPOCH * 1000), '
+    substituteInPlace webpack.config.js \
+      --replace-fail 'new Date()' 'new Date(process.env.SOURCE_DATE_EPOCH * 1000)'
+  '';
+
+  preBuild = ''
+    releaseDate=$(sed -nE 's/^##+ \[${lib.escapeRegex finalAttrs.version}\] - ([0-9-]+)$/\1/p' CHANGELOG.md)
+    if [ -z "$releaseDate" ]; then
+      echo "no release date for ${finalAttrs.version} in CHANGELOG.md" >&2
+      exit 1
+    fi
+    export SOURCE_DATE_EPOCH=$(date -u -d "$releaseDate" +%s)
+  '';
+
+  # The "prod" task without linting and creating the release zip. The
+  # postinstall script patches dependencies and is not run by npmConfigHook.
+  buildPhase = ''
+    runHook preBuild
+
+    npm run postinstall
+    npx grunt \
+      clean:config exec:generateConfig findModules webpack:web copy:standalone
+
+    runHook postBuild
+  '';
+
   installPhase = ''
-    mkdir -p "$out/share/cyberchef"
-    mkdir -p "$out/bin"
+    runHook preInstall
 
-    mv "CyberChef_v${version}.html" index.html
-    mv * "$out/share/cyberchef"
+    # The standalone page replaces the regular one, which links to the release zip
+    rm build/prod/index.html{,.gz,.br} build/prod/BundleAnalyzerReport.html
+    mv "build/prod/CyberChef_v${finalAttrs.version}.html" build/prod/index.html
+
+    mkdir -p $out/share $out/bin
+    cp -r build/prod $out/share/cyberchef
 
     cat <<INI > $out/bin/cyberchef
     #!/bin/sh
     xdg-open $out/share/cyberchef/index.html
     INI
-
     chmod +x $out/bin/cyberchef
 
-    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/cyberchef.png
+    install -Dm444 src/web/static/images/cyberchef-512x512.png \
+      $out/share/icons/hicolor/512x512/apps/cyberchef.png
 
-    mkdir -p $out/share/applications/
-    cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
+    runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cyberchef";
+      desktopName = "Cyberchef";
+      exec = "cyberchef";
+      icon = "cyberchef";
+      comment = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
+      categories = [ "Development" ];
+    })
+  ];
+
   meta = {
     description = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
     homepage = "https://gchq.github.io/CyberChef";
-    changelog = "https://github.com/gchq/CyberChef/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/gchq/CyberChef/blob/v${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       sebastianblunt
       aldenparker
@@ -65,4 +102,4 @@ stdenv.mkDerivation {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
   };
-}
+})
