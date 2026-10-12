From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mas: build from source
Date: Mon, 12 Oct 2026 18:25:00 +0000
Message-ID: <573304.patch.3dde724fc835@nixpkgs.nixlore.dev>
In-Reply-To: <573304@nixpkgs.nixlore.dev>
References: <573304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573304/commits/3dde724fc835a6b02d109bea727e8d8bbde2dace
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/nix-build.patch |  31 +++++++
 pkgs/by-name/ma/mas/package.nix     | 123 +++++++++++++++++++++-------
 pkgs/by-name/ma/mas/update.sh       |  17 ----
 3 files changed, 126 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ma/mas/nix-build.patch
 delete mode 100755 pkgs/by-name/ma/mas/update.sh

diff --git a/pkgs/by-name/ma/mas/nix-build.patch b/pkgs/by-name/ma/mas/nix-build.patch
new file mode 100644
index 000000000000..96ee8cce2ac2
--- /dev/null
+++ b/pkgs/by-name/ma/mas/nix-build.patch
@@ -0,0 +1,31 @@
+Keep strict memory safety checks without treating new compiler warnings
+as errors. Swift 6.4 warns about redundant unsafe markers.
+
+Disable the build-info plugin, which requires Git metadata unavailable in
+source archives. The package generates fixed build information instead.
+
+Remove the host private-framework search path so the Nix Apple SDK hook
+can supply the framework paths.
+
+--- a/Package.swift
++++ b/Package.swift
+@@ -13,3 +13,2 @@
+ 	.strictMemorySafety(),
+-	.treatAllWarnings(as: .error),
+ ]
+@@ -29,6 +28,5 @@
+ 	],
+ 	targets: [
+-		.plugin(name: "MASBuildToolPlugin", capability: .buildTool()),
+ 		.target(name: "PrivateFrameworks"),
+ 		.executableTarget(
+ 			name: "mas",
+@@ -43,8 +41,6 @@
+ 				"SwiftSoup",
+ 			],
+ 			swiftSettings: swiftSettings,
+-			linkerSettings: [.unsafeFlags(["-F", "/System/Library/PrivateFrameworks"])],
+-			plugins: [.plugin(name: "MASBuildToolPlugin")],
+ 		),
+ 		.testTarget(
+ 			name: "MASTests",
diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 9905d36b58fb..52f10b398e7a 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -1,59 +1,103 @@
 {
-  lib,
-  stdenvNoCC,
-  fetchurl,
+  apple-sdk,
+  darwin,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
   installShellFiles,
   jq,
-  libarchive,
-  p7zip,
+  lib,
+  nix-update-script,
+  stdenv,
+  swift,
+  swiftpm,
+  testers,
   versionCheckHook,
   zsh,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mas";
   version = "7.0.0";
 
-  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "mas-cli";
+    repo = "mas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HauB/3kDR5q8Dug9VLPJGPonUG5dtPY0mr3QyLplfNQ=";
+  };
 
-  # nix store prefetch-file https://github.com/mas-cli/mas/releases/download/v$VERSION/mas-$VERSION-arm64.pkg
-  src = fetchurl {
-    url = "https://github.com/mas-cli/mas/releases/download/v${finalAttrs.version}/mas-${finalAttrs.version}-arm64.pkg";
-    hash = "sha256-vCGKhUyF2eHJVJapayYoe7ZgVrlWiLkPkdBPpi7SG3U=";
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-cY/139jvYr3uhlA1bSAhpospNV9feoc68l658cCUJls=";
   };
 
+  patches = [ ./nix-build.patch ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    apple-sdk.privateFrameworksHook
+    darwin.sigtool
     installShellFiles
-    libarchive
-    p7zip
+    swift
+    swiftpm
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
+  postPatch = ''
+    # Swift Testing must use at least the toolchain's deployment target.
+    substituteInPlace Package.swift \
+      --replace-fail '.macOS(.v13)' '.macOS("${stdenv.hostPlatform.darwinMinVersion}")'
+
+    # Source archives have no Git metadata; generate fixed build information.
+    cat > Sources/mas/MAS+BuildInfo.swift <<'EOF'
+    extension MAS {
+      static let version = "${finalAttrs.version}"
+      static let distribution = "nixpkgs"
+      static let gitOrigin = "https://github.com/mas-cli/mas"
+      static let gitRevision = "${finalAttrs.src.tag}"
+      static let swiftVersion = "${swift.version}"
+      static let swiftDriverVersion = "${swift.version}"
+    }
+    EOF
+  '';
 
-    7z x $src
-    bsdtar -xf Payload~
+  # Swift Build fails to link private frameworks and sign
+  # resource-only bundles in nixpkgs.
+  swiftpmFlags = [ "--build-system=native" ];
 
-    runHook postUnpack
-  '';
+  doCheck = true;
 
-  dontConfigure = true;
-  dontBuild = true;
-  strictDeps = true;
+  checkPhase = ''
+    runHook preCheck
+
+    # Use the upstream test script with its default debug configuration.
+    # Supply the version because source archives have no Git metadata.
+    flagsArray=()
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
+    MAS_VERSION=${finalAttrs.version} ${lib.getExe zsh} -Ndefgku Scripts/test \
+      --disable-sandbox -j "$NIX_BUILD_CORES" \
+      -Xswiftc -module-cache-path -Xswiftc "$NIX_BUILD_TOP/module-cache" \
+      "''${flagsArray[@]}"
+
+    runHook postCheck
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    installBin usr/local/opt/mas/bin/mas
-    install -D --mode=755 usr/local/opt/mas/libexec/bin/mas "$out/libexec/bin/mas"
+    installBin Scripts/mas
+    install -D --mode=755 "$(swiftpmBinPath)/mas" "$out/libexec/bin/mas"
 
     substituteInPlace "$out/bin/mas" \
       --replace-fail "#!/bin/zsh" "#!${lib.getExe zsh}" \
       --replace-fail "/usr/bin/jq" "${lib.getExe jq}"
 
-    installManPage usr/local/opt/mas/share/man/man1/mas.1
-    installShellCompletion --bash usr/local/opt/mas/etc/bash_completion.d/mas
-    installShellCompletion --fish usr/local/opt/mas/share/fish/vendor_completions.d/mas.fish
+    swift package --disable-sandbox --build-system=native generate-manual \
+      --date "$(date -u -d "@$SOURCE_DATE_EPOCH" +%F)"
+    installManPage .build/plugins/GenerateManual/outputs/mas/mas.1
+    installShellCompletion --bash contrib/completion/mas.bash
+    installShellCompletion --fish contrib/completion/mas.fish
 
     runHook postInstall
   '';
@@ -61,7 +105,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Exercise the wrapper's jq pipeline without making an App Store request.
+    "$out/bin/mas" lookup --help > lookup-help.txt
+    grep -F 'USAGE: mas lookup' lookup-help.txt
+
+    runHook postInstallCheck
+  '';
+
+  passthru.tests.lookup = testers.runCommand {
+    name = "mas-test-lookup";
+    script = ''
+      # Query Xcode without an App Store account or installing anything.
+      ${lib.getExe finalAttrs.finalPackage} lookup 497799835 > lookup.txt
+      grep -E '^App .* Xcode$' lookup.txt
+
+      touch "$out"
+    '';
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--subpackage=swiftpmDeps.vendorStaging" ];
+  };
 
   meta = {
     description = "Mac App Store command line interface";
diff --git a/pkgs/by-name/ma/mas/update.sh b/pkgs/by-name/ma/mas/update.sh
deleted file mode 100755
index 6ed1b5b71a3c..000000000000
--- a/pkgs/by-name/ma/mas/update.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nurl gnused
-
-set -eu
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
-
-VERSION="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/mas-cli/mas/releases/latest \
-  | jq -r '.tag_name | ltrimstr("v")')"
-
-URL="https://github.com/mas-cli/mas/releases/download/v${VERSION}/mas-${VERSION}-arm64.pkg"
-HASH=$(nurl --hash --expr \
-    "(import <nixpkgs> { }).fetchurl { url = \"$URL\"; }")
-
-sed -i "s/version = \".*\"/version = \"$VERSION\"/" "$NIX_DRV"
-sed -i "/arm64.pkg\";/{n; s|hash = \"sha256-.\{44\}\"|hash = \"$HASH\"|}" "$NIX_DRV"
