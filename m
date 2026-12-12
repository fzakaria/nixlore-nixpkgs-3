From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] rea: build macOS Swift helpers
Date: Sat, 12 Dec 2026 20:05:23 +0000
Message-ID: <601512.patch.c24378ce6b0c@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/c24378ce6b0c7167766c163d9592511bf66542cc
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200523.3FoGCyF3mLFzSpD1JLa18Ddle0G3zviapg9dDkMDi64@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/darwin-helpers.nix | 41 ++++++++++++++++++++++++++
 pkgs/by-name/re/rea/package.nix        |  9 ++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/re/rea/darwin-helpers.nix

diff --git a/pkgs/by-name/re/rea/darwin-helpers.nix b/pkgs/by-name/re/rea/darwin-helpers.nix
new file mode 100644
index 000000000000..e784c5ffaf2c
--- /dev/null
+++ b/pkgs/by-name/re/rea/darwin-helpers.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  swift,
+  src,
+  version,
+}:
+
+stdenv.mkDerivation {
+  pname = "rea-darwin-helpers";
+  inherit src version;
+
+  strictDeps = true;
+  nativeBuildInputs = [ swift ];
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    swiftc -O -parse-as-library -target ${stdenv.hostPlatform.swift.triple} \
+      bridge/process/ProcessRunTokenReader.swift \
+      bridge/process/ProcessRunTokenReaderMain.swift \
+      -o rea-process-token-reader
+
+    ln -s "$PWD/bridge/native/ReaNativeUI.swift" main.swift
+    swiftc -O -target ${stdenv.hostPlatform.swift.triple} bridge/native/NativeUIChildren.swift \
+      bridge/native/NativeUIValues.swift main.swift -o rea-native-ui
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 rea-process-token-reader "$out/bin/rea-process-token-reader"
+    install -Dm755 rea-native-ui "$out/bin/rea-native-ui"
+    runHook postInstall
+  '';
+
+  meta = {
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 3d7827e76ee9..9c6295e3df3a 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -98,6 +98,15 @@ buildNpmPackage (finalAttrs: {
     + lib.optionalString hostPlatform.isDarwin ''
       install -m755 ${nodePty}/spawn-helper "$ptyRoot/spawn-helper"
     ''
+  )
+  + lib.optionalString hostPlatform.isDarwin (
+    let
+      helpers = callPackage ./darwin-helpers.nix { inherit (finalAttrs) src version; };
+    in
+    ''
+      install -m755 ${helpers}/bin/rea-process-token-reader "$packageRoot/bridge/process/"
+      install -m755 ${helpers}/bin/rea-native-ui "$packageRoot/bridge/native/"
+    ''
   );
 
   nativeInstallCheckInputs = [ versionCheckHook ];
