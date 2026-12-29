From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] bitwarden-directory-connector{,-cli}: add darwin support
Date: Tue, 29 Dec 2026 09:56:38 +0000
Message-ID: <608865.patch.5d1d8364d739@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/5d1d8364d739a125784ffd386498823118715880
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095638.CBK29qGrpvo0n7hfWiOjznfK8KiLKHwr0VPGVdsDuls@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector/package.nix | 35 ++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 23f1440f73a9..4580e83a6ddb 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   cargo,
+  darwin,
   electron,
   fetchFromGitHub,
   nix-update-script,
@@ -9,6 +10,7 @@
   nodejs-slim_26,
   rustc,
   rustPlatform,
+  stdenv,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   cli ? false,
@@ -57,6 +59,14 @@ buildNpmPackage (finalAttrs: {
   npmFlags = [ "--engine-strict" ];
   npmBuildScript = if cli then "build:cli:prod" else "build:dist";
 
+  # TODO: Builds can't run these macOS tools, remove once @napi-rs/cli >= 3.11.0
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace node_modules/@napi-rs/cli/dist/cli.js \
+      --replace-fail /bin/ps ${darwin.ps}/bin/ps \
+      --replace-fail /usr/sbin/ioreg ${darwin.IOKitTools}/bin/ioreg \
+      --replace-fail /usr/sbin/sysctl ${darwin.system_cmds}/bin/sysctl
+  '';
+
   postBuild = lib.optionalString cli ''
     npm run build:native:release
     npm run copy:native:build-cli
@@ -81,14 +91,19 @@ buildNpmPackage (finalAttrs: {
 
         rm -r native/target
 
+        cp -r ${electron.dist} electron-dist
+        chmod -R u+w electron-dist
+
         npm exec electron-builder -- \
           --dir \
-          -c.electronDist=${electron.dist} \
+          -c.electronDist=electron-dist \
           -c.electronVersion=${electron.version} \
           -c.files='!node_modules/!(dc-native)/**' \
+          -c.mac.identity=null \
           -c.npmRebuild=false
-
-        mkdir -p $out/share/bitwarden-directory-connector $out/bin
+      ''
+      + lib.optionalString stdenv.hostPlatform.isLinux ''
+        mkdir -p $out/share/bitwarden-directory-connector
         cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
 
         makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
@@ -96,6 +111,15 @@ buildNpmPackage (finalAttrs: {
           --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
           --set-default ELECTRON_IS_DEV 0 \
           --inherit-argv0
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        mkdir -p $out/Applications
+        cp -r dist/mac*/"Bitwarden Directory Connector.app" $out/Applications
+
+        makeWrapper "$out/Applications/Bitwarden Directory Connector.app/Contents/MacOS/Bitwarden Directory Connector" \
+          $out/bin/bitwarden-directory-connector
+      ''
+      + ''
 
         runHook postInstall
       '';
@@ -130,7 +154,10 @@ buildNpmPackage (finalAttrs: {
       Silver-Golden
       SuperSandro2000
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = finalAttrs.pname;
+  }
+  // lib.optionalAttrs (!cli) {
+    mainDarwinApp = "Bitwarden Directory Connector.app";
   };
 })
