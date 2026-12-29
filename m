From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] bitwarden-directory-connector{,-cli}: merge build logic
Date: Tue, 29 Dec 2026 09:56:31 +0000
Message-ID: <608865.patch.8e425d782450@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/8e425d782450c81d8cad15bb4982f8d4f6df9f0c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095631.pBTKAscaSwdeeBwScMeSazMpN2VxTPP4mo0MshLGAuM@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector/default.nix | 256 ++++++++----------
 pkgs/top-level/all-packages.nix               |   6 +-
 2 files changed, 120 insertions(+), 142 deletions(-)

diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index 03093480b28f..32ac36cc8257 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -12,148 +12,128 @@
   rustPlatform,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  cli ? false,
 }:
 
-let
-  common =
-    {
-      name,
-      npmBuildScript,
-      installPhase,
-      postBuild ? "",
-      doInstallCheck ? false,
-    }:
-    buildNpmPackage (finalAttrs: {
-      pname = name;
-      version = "2026.11.0";
-      nodejs = nodejs-slim_26;
-
-      src = fetchFromGitHub {
-        owner = "bitwarden";
-        repo = "directory-connector";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-45hQxQHkMPlVa4FkR9USpuL3ShQXcHvuZ3OVo6i9DyA=";
-      };
-
-      postPatch = ''
-        substituteInPlace package.json \
-          --replace-fail '"preinstall": "npm run sub:init",' "" \
-          --replace-fail "cd native && npm install && npm run build:release" "cd native && npm run build:release"
-
-        substituteInPlace electron-builder.json \
-          --replace-fail '"afterSign": "scripts/notarize.mjs",' ""
-
-        substituteInPlace webpack.cli.mjs \
-          --replace-fail '"source-map"' false
-      '';
+buildNpmPackage (finalAttrs: {
+  pname = "bitwarden-directory-connector" + lib.optionalString cli "-cli";
+  version = "2026.11.0";
+  nodejs = nodejs-slim_26;
 
-      npmDepsFetcherVersion = 2;
-      npmDepsHash = "sha256-j09yDTZRw+h+NTOeD0wPl+S6fHPc2AnPYmDAwsJSZ64=";
-
-      cargoRoot = "native";
-      cargoDeps = rustPlatform.fetchCargoVendor {
-        inherit (finalAttrs)
-          pname
-          src
-          version
-          cargoRoot
-          ;
-        hash = "sha256-1YcdUuAAIFevZJg4dY9xEBw0TLsUFoMGoMW7ZPKbqjQ=";
-      };
-
-      env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-      makeCacheWritable = true;
-      inherit
-        npmBuildScript
-        postBuild
-        installPhase
-        doInstallCheck
-        ;
-
-      preBuild = ''
-        ln -s ../node_modules native/node_modules
-      '';
+  src = fetchFromGitHub {
+    owner = "bitwarden";
+    repo = "directory-connector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-45hQxQHkMPlVa4FkR9USpuL3ShQXcHvuZ3OVo6i9DyA=";
+  };
 
-      nativeInstallCheckInputs = [
-        versionCheckHook
-        writableTmpDirAsHomeHook
-      ];
-      versionCheckKeepEnvironment = [ "HOME" ];
-
-      buildInputs = [
-        libsecret
-      ];
-
-      nativeBuildInputs = [
-        cargo
-        finalAttrs.nodejs.npm
-        (python3.withPackages (ps: with ps; [ setuptools ]))
-        pkg-config
-        rustc
-        rustPlatform.cargoSetupHook
-      ];
-
-      meta = {
-        description = "LDAP connector for Bitwarden";
-        homepage = "https://github.com/bitwarden/directory-connector";
-        license = lib.licenses.gpl3Only;
-        maintainers = with lib.maintainers; [
-          Silver-Golden
-          SuperSandro2000
-        ];
-        platforms = lib.platforms.linux;
-        mainProgram = name;
-      };
-    });
-in
-{
-  bitwarden-directory-connector = common {
-    name = "bitwarden-directory-connector";
-    npmBuildScript = "build:dist";
-    installPhase = ''
-      runHook preInstall
-
-      rm -r native/target
-
-      npm exec electron-builder -- \
-        --dir \
-        -c.electronDist=${electron.dist} \
-        -c.electronVersion=${electron.version} \
-        -c.files='!node_modules/!(dc-native)/**' \
-        -c.npmRebuild=false
-
-      mkdir -p $out/share/bitwarden-directory-connector $out/bin
-      cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
-
-      makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
-        --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --set-default ELECTRON_IS_DEV 0 \
-        --inherit-argv0
-
-      runHook postInstall
-    '';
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
   };
 
-  bitwarden-directory-connector-cli = common {
-    name = "bitwarden-directory-connector-cli";
-    npmBuildScript = "build:cli:prod";
-    postBuild = ''
-      npm run build:native:release
-      npm run copy:native:build-cli
-    '';
-    doInstallCheck = true;
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/libexec/bitwarden-directory-connector
-      cp -R build-cli $out/libexec/bitwarden-directory-connector
-
-      makeWrapper ${lib.getExe nodejs-slim_26} $out/bin/bitwarden-directory-connector-cli \
-        --add-flags $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
-
-      runHook postInstall
-    '';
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
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fd4946296e6..f38cf74b672f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1217,10 +1217,8 @@ with pkgs;
 
   craftos-pc-accelerated = craftos-pc.override { enableLuaJIT = true; };
 
-  inherit (callPackages ../tools/security/bitwarden-directory-connector { })
-    bitwarden-directory-connector-cli
-    bitwarden-directory-connector
-    ;
+  bitwarden-directory-connector = callPackage ../tools/security/bitwarden-directory-connector { };
+  bitwarden-directory-connector-cli = bitwarden-directory-connector.override { cli = true; };
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
