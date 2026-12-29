From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] bitwarden-directory-connector{,-cli}: migrate to by-name
Date: Tue, 29 Dec 2026 09:56:32 +0000
Message-ID: <608865.patch.63c7987d03ec@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/63c7987d03eceb40630a7de668fc5a9d049e54e6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095632.Js5Q42P3cfccfEAq9EHDatYDUCJYo8IzgryisM7m6rk@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../package.nix                               |   3 +
 .../bitwarden-directory-connector/package.nix | 139 ++++++++++++++++++
 .../bitwarden-directory-connector/default.nix | 139 ------------------
 pkgs/top-level/all-packages.nix               |   3 -
 4 files changed, 142 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/bi/bitwarden-directory-connector-cli/package.nix
 create mode 100644 pkgs/by-name/bi/bitwarden-directory-connector/package.nix
 delete mode 100644 pkgs/tools/security/bitwarden-directory-connector/default.nix

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector-cli/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector-cli/package.nix
new file mode 100644
index 000000000000..6efe9d083066
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-directory-connector-cli/package.nix
@@ -0,0 +1,3 @@
+{ bitwarden-directory-connector }:
+
+bitwarden-directory-connector.override { cli = true; }
diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
new file mode 100644
index 000000000000..32ac36cc8257
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  buildNpmPackage,
+  cargo,
+  electron,
+  fetchFromGitHub,
+  libsecret,
+  nodejs-slim_26,
+  pkg-config,
+  python3,
+  rustc,
+  rustPlatform,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  cli ? false,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "bitwarden-directory-connector" + lib.optionalString cli "-cli";
+  version = "2026.11.0";
+  nodejs = nodejs-slim_26;
+
+  src = fetchFromGitHub {
+    owner = "bitwarden";
+    repo = "directory-connector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-45hQxQHkMPlVa4FkR9USpuL3ShQXcHvuZ3OVo6i9DyA=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"preinstall": "npm run sub:init",' "" \
+      --replace-fail "cd native && npm install && npm run build:release" "cd native && npm run build:release"
+
+    substituteInPlace electron-builder.json \
+      --replace-fail '"afterSign": "scripts/notarize.mjs",' ""
+
+    substituteInPlace webpack.cli.mjs \
+      --replace-fail '"source-map"' false
+  '';
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-j09yDTZRw+h+NTOeD0wPl+S6fHPc2AnPYmDAwsJSZ64=";
+
+  cargoRoot = "native";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      src
+      version
+      cargoRoot
+      ;
+    hash = "sha256-1YcdUuAAIFevZJg4dY9xEBw0TLsUFoMGoMW7ZPKbqjQ=";
+  };
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  makeCacheWritable = true;
+  npmBuildScript = if cli then "build:cli:prod" else "build:dist";
+
+  preBuild = ''
+    ln -s ../node_modules native/node_modules
+  '';
+
+  postBuild = lib.optionalString cli ''
+    npm run build:native:release
+    npm run copy:native:build-cli
+  '';
+
+  installPhase =
+    if cli then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/libexec/bitwarden-directory-connector
+        cp -R build-cli $out/libexec/bitwarden-directory-connector
+
+        makeWrapper ${lib.getExe finalAttrs.nodejs} $out/bin/bitwarden-directory-connector-cli \
+          --add-flags $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        rm -r native/target
+
+        npm exec electron-builder -- \
+          --dir \
+          -c.electronDist=${electron.dist} \
+          -c.electronVersion=${electron.version} \
+          -c.files='!node_modules/!(dc-native)/**' \
+          -c.npmRebuild=false
+
+        mkdir -p $out/share/bitwarden-directory-connector $out/bin
+        cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
+
+        makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
+          --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          --set-default ELECTRON_IS_DEV 0 \
+          --inherit-argv0
+
+        runHook postInstall
+      '';
+
+  doInstallCheck = cli;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  buildInputs = [
+    libsecret
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    finalAttrs.nodejs.npm
+    (python3.withPackages (ps: with ps; [ setuptools ]))
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  meta = {
+    description = "LDAP connector for Bitwarden";
+    homepage = "https://github.com/bitwarden/directory-connector";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      Silver-Golden
+      SuperSandro2000
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = finalAttrs.pname;
+  };
+})
diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
deleted file mode 100644
index 32ac36cc8257..000000000000
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  cargo,
-  electron,
-  fetchFromGitHub,
-  libsecret,
-  nodejs-slim_26,
-  pkg-config,
-  python3,
-  rustc,
-  rustPlatform,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-  cli ? false,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "bitwarden-directory-connector" + lib.optionalString cli "-cli";
-  version = "2026.11.0";
-  nodejs = nodejs-slim_26;
-
-  src = fetchFromGitHub {
-    owner = "bitwarden";
-    repo = "directory-connector";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-45hQxQHkMPlVa4FkR9USpuL3ShQXcHvuZ3OVo6i9DyA=";
-  };
-
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"preinstall": "npm run sub:init",' "" \
-      --replace-fail "cd native && npm install && npm run build:release" "cd native && npm run build:release"
-
-    substituteInPlace electron-builder.json \
-      --replace-fail '"afterSign": "scripts/notarize.mjs",' ""
-
-    substituteInPlace webpack.cli.mjs \
-      --replace-fail '"source-map"' false
-  '';
-
-  npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-j09yDTZRw+h+NTOeD0wPl+S6fHPc2AnPYmDAwsJSZ64=";
-
-  cargoRoot = "native";
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
-      pname
-      src
-      version
-      cargoRoot
-      ;
-    hash = "sha256-1YcdUuAAIFevZJg4dY9xEBw0TLsUFoMGoMW7ZPKbqjQ=";
-  };
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  makeCacheWritable = true;
-  npmBuildScript = if cli then "build:cli:prod" else "build:dist";
-
-  preBuild = ''
-    ln -s ../node_modules native/node_modules
-  '';
-
-  postBuild = lib.optionalString cli ''
-    npm run build:native:release
-    npm run copy:native:build-cli
-  '';
-
-  installPhase =
-    if cli then
-      ''
-        runHook preInstall
-
-        mkdir -p $out/libexec/bitwarden-directory-connector
-        cp -R build-cli $out/libexec/bitwarden-directory-connector
-
-        makeWrapper ${lib.getExe finalAttrs.nodejs} $out/bin/bitwarden-directory-connector-cli \
-          --add-flags $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
-
-        runHook postInstall
-      ''
-    else
-      ''
-        runHook preInstall
-
-        rm -r native/target
-
-        npm exec electron-builder -- \
-          --dir \
-          -c.electronDist=${electron.dist} \
-          -c.electronVersion=${electron.version} \
-          -c.files='!node_modules/!(dc-native)/**' \
-          -c.npmRebuild=false
-
-        mkdir -p $out/share/bitwarden-directory-connector $out/bin
-        cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
-
-        makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
-          --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-          --set-default ELECTRON_IS_DEV 0 \
-          --inherit-argv0
-
-        runHook postInstall
-      '';
-
-  doInstallCheck = cli;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-
-  buildInputs = [
-    libsecret
-  ];
-
-  nativeBuildInputs = [
-    cargo
-    finalAttrs.nodejs.npm
-    (python3.withPackages (ps: with ps; [ setuptools ]))
-    pkg-config
-    rustc
-    rustPlatform.cargoSetupHook
-  ];
-
-  meta = {
-    description = "LDAP connector for Bitwarden";
-    homepage = "https://github.com/bitwarden/directory-connector";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      Silver-Golden
-      SuperSandro2000
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = finalAttrs.pname;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f38cf74b672f..f10d5117aaa5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1217,9 +1217,6 @@ with pkgs;
 
   craftos-pc-accelerated = craftos-pc.override { enableLuaJIT = true; };
 
-  bitwarden-directory-connector = callPackage ../tools/security/bitwarden-directory-connector { };
-  bitwarden-directory-connector-cli = bitwarden-directory-connector.override { cli = true; };
-
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
