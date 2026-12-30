From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iscc: modernize
Date: Wed, 30 Dec 2026 23:09:22 +0000
Message-ID: <609604.patch.304373dd1134@nixpkgs.nixlore.dev>
In-Reply-To: <609604@nixpkgs.nixlore.dev>
References: <609604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609604/commits/304373dd11341a0da10815a34cd71f949294b1d0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/is/iscc/iscc.sh     |  24 +++++++
 pkgs/by-name/is/iscc/package.nix | 113 +++++++++++++++++++------------
 2 files changed, 95 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/is/iscc/iscc.sh

diff --git a/pkgs/by-name/is/iscc/iscc.sh b/pkgs/by-name/is/iscc/iscc.sh
new file mode 100644
index 000000000000..9bb4dcc9e8dd
--- /dev/null
+++ b/pkgs/by-name/is/iscc/iscc.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+export PATH="@path@:$PATH"
+export WINEDEBUG="${WINEDEBUG:--all}"
+export WINEDLLOVERRIDES="${WINEDLLOVERRIDES:-mscoree=;winemenubuilder.exe=}"
+
+if [[ -z "${WINEPREFIX:-}" ]]; then
+  WINEPREFIX="$(mktemp -d)"
+  export WINEPREFIX
+  trap 'wineserver -k || true; rm -rf "$WINEPREFIX"' EXIT
+fi
+
+args=()
+for arg in "$@"; do
+  # ISCC parses a leading / as an option
+  if [[ "$arg" == /* && -f "$arg" ]]; then
+    arg="$(winepath -w "$arg")"
+  fi
+  args+=("$arg")
+done
+
+wine "@out@/share/iscc/ISCC.exe" "${args[@]}"
diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index aa406e4e0a4c..53f8a898824e 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -1,72 +1,101 @@
 {
-  stdenvNoCC,
+  lib,
   fetchurl,
+  bashNonInteractive,
+  coreutils,
   innoextract,
-  runtimeShell,
+  nix-update-script,
+  runCommand,
+  stdenvNoCC,
   wineWow64Packages,
-  lib,
 }:
 
-let
-  version = "6.4.1";
-  tagVersion = lib.replaceStrings [ "." ] [ "_" ] version;
-in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iscc";
-  inherit version;
+  version = "6.4.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
-    url = "https://github.com/jrsoftware/issrc/releases/download/is-${tagVersion}/innosetup-${version}.exe";
+    url = "https://github.com/jrsoftware/issrc/releases/download/is-${
+      lib.replaceString "." "_" finalAttrs.version
+    }/innosetup-${finalAttrs.version}.exe";
     hash = "sha256-9Bdg4fGuFdIIm7arFi4hcguSrnUG7XBmezkgAGPWjjQ=";
   };
-  nativeBuildInputs = [
-    innoextract
-    wineWow64Packages.stable
-  ];
-  unpackPhase = ''
-    runHook preUnpack
 
-    innoextract $src
+  nativeBuildInputs = [ innoextract ];
+  buildInputs = [ bashNonInteractive ];
 
-    runHook postUnpack
-  '';
-  dontBuild = true;
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/bin"
-    cp -r ./app/* "$out/bin"
+    mkdir -p $out/{bin,share/iscc}
+    cp -r . $out/share/iscc
 
-    cat << 'EOF' > "$out/bin/iscc"
-    #!${runtimeShell}
-    export PATH=${wineWow64Packages.stable}/bin:$PATH
-    export WINEDLLOVERRIDES="mscoree=" # disable mono
+    substitute ${./iscc.sh} $out/bin/iscc \
+      --replace-fail "@out@" "$out" \
+      --replace-fail "@path@" "${
+        lib.makeBinPath [
+          coreutils
+          wineWow64Packages.stable
+        ]
+      }"
+    chmod +x $out/bin/iscc
 
-    # Solves PermissionError: [Errno 13] Permission denied: '/homeless-shelter/.wine'
-    export HOME=$(mktemp -d)
+    runHook postInstall
+  '';
 
-    wineInputFile=$(${wineWow64Packages.stable}/bin/wine winepath -w $1)
-    ${wineWow64Packages.stable}/bin/wine "$out/bin/ISCC.exe" "$wineInputFile"
-    EOF
+  dontBuild = true;
+  dontConfigure = true;
 
-    substituteInPlace $out/bin/iscc \
-      --replace "\$out" "$out"
+  sourceRoot = "app";
 
-    chmod +x "$out/bin/iscc"
+  unpackCmd = "innoextract --silent $curSrc";
 
-    runHook postInstall
-  '';
+  passthru = {
+    tests.compile =
+      runCommand "iscc-compile-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            innoextract
+          ];
+        }
+        ''
+          mkdir "my project"
+          echo nixpkgs > "my project/readme.txt"
+          cat > "my project/setup.iss" <<EOF
+          [Setup]
+          AppName=Nixpkgs
+          AppVersion=1.0
+          DefaultDirName={autopf}\Nixpkgs
+          [Files]
+          Source: "readme.txt"; DestDir: "{app}"
+          EOF
 
-  # Stripping causes `$out/bin/Setup.e32` to lose something important and causes the built windows installers to not run on windows "This app can't run on your PC".
-  # They worked in wine but not on real windows.
-  dontStrip = 1;
+          iscc "/O$out" /Fnixpkgs "$PWD/my project/setup.iss"
+          innoextract "$out/nixpkgs.exe"
+          cmp app/readme.txt "my project/readme.txt"
+        '';
+    updateScript = nix-update-script {
+      extraArgs = [
+        # four-part tags are previews
+        "--version-regex"
+        "is-(\\d+)_(\\d+)_(\\d+)$"
+      ];
+    };
+  };
 
   meta = {
     description = "Compiler for Inno Setup, a tool for creating Windows installers";
     homepage = "https://jrsoftware.org/isinfo.php";
-    changelog = "https://jrsoftware.org/files/is6-whatsnew.htm";
+    changelog = "https://jrsoftware.org/files/is${lib.versions.major finalAttrs.version}-whatsnew.htm";
     license = lib.licenses.unfreeRedistributable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ liberodark ];
+    # aarch64 Wine can't run x86 binaries
+    platforms = [ "x86_64-linux" ];
     mainProgram = "iscc";
-    platforms = wineWow64Packages.stable.meta.platforms;
   };
-}
+})
