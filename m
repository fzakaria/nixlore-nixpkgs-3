From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dashbeam: update to 0.7.4 and split CLI output
Date: Wed, 21 Oct 2026 09:43:19 +0000
Message-ID: <576756.patch.50c143a2bb5c@nixpkgs.nixlore.dev>
In-Reply-To: <576756@nixpkgs.nixlore.dev>
References: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756/commits/50c143a2bb5c29107b44a0f8d0daa3bdead48f46
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021094319.WPJ5ixEPWC2UH9ZS5kVNJROz5ZwQPNbQRVd5CAA90oU@z>

Upgrade from 0.7.2 to 0.7.4, which includes the agent CLI upstream, and package the desktop app and CLI as separate derivations from the shared source. Keep the CLI available as dashbeam.cli and the top-level dashbeam-cli alias for build and cache traversal.

https://github.com/tonyantony300/dashbeam/compare/v0.7.2...v0.7.4

Assisted-by: Codex CLI 0.177.4 (model auto/deepseek-v4.1-flash)
---
 pkgs/by-name/da/dashbeam/package.nix | 93 +++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix      |  2 +
 2 files changed, 72 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/da/dashbeam/package.nix b/pkgs/by-name/da/dashbeam/package.nix
index b1f49d22a903..bee26e97ca56 100644
--- a/pkgs/by-name/da/dashbeam/package.nix
+++ b/pkgs/by-name/da/dashbeam/package.nix
@@ -15,6 +15,7 @@
   libsoup_3,
   glib-networking,
   openssl,
+  aws-lc,
   libayatana-appindicator,
   librsvg,
   dbus,
@@ -23,32 +24,72 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "dashbeam";
-  version = "0.7.2";
-
-  __structuredAttrs = true;
+let
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "tonyantony300";
     repo = "dashbeam";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-5dcG2Hw+dI/UGY0wbxJW3AGq29Wpx+FHh+s90667Lco=";
+    rev = "v0.7.4";
+    hash = "sha256-Mpui0swLZvEuGxRfluDdEJ4dqxOZNd2YfJWNcJMq1Zo=";
   };
 
+  commonMeta = {
+    description = "P2P file transfer with NAT hole punching, built on iroh";
+    longDescription = ''
+      P2P file transfer with NAT hole punching, built on iroh. Nearby device
+      discovery uses mDNS on UDP port 5353. On NixOS, allow it with
+      `networking.firewall.allowedUDPPorts = [ 5353 ];` if nearby devices cannot
+      see each other. Manual tickets, paired devices and relay connections do not
+      depend on mDNS.
+    '';
+    homepage = "https://github.com/tonyantony300/dashbeam";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ myul ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+
+  dashbeam-cli = rustPlatform.buildRustPackage {
+    pname = "dashbeam-cli";
+    inherit version src;
+
+    cargoRoot = "engine";
+    buildAndTestSubdir = "engine";
+    cargoBuildFlags = [
+      "--package"
+      "dashbeam-cli"
+    ];
+    cargoHash = "sha256-Xs2BJM9iPBRXDlFIlG6L+THtyetPrRDxCaxV9H4sZ4k=";
+
+    doCheck = false;
+
+    meta = commonMeta // {
+      description = "P2P file transfer CLI and MCP server";
+      mainProgram = "dashbeam";
+    };
+  };
+
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dashbeam";
+  inherit version src;
+
+  __structuredAttrs = true;
+
   # The Cargo workspace lives in src-tauri/; engine/ is a path dependency of it.
   # cargo-tauri.hook only points CARGO_TARGET_DIR at ./target when this is set,
   # and its install step reads $targetDir/bundle/deb/*/data/usr -- without it the
   # artifacts land in src-tauri/target and that glob matches nothing.
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoHash = "sha256-7g4LlSm+/FOgE0awN9HQ8AtPCk+UnVghWqDIGpuBLGA=";
+  cargoHash = "sha256-5xSconr5TISsldfKXHXALBNpxce8Zdym+80Q21S4Hd8=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-oDk6jPkDz84Bsxpp0tkuYzAf0XGLMZEecCu1nxdV3D0=";
+    hash = "sha256-aZm/RYtr38pA/O50wF8+W0wQoxTkix7r/dK4Y3zQ4gU=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +107,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
     libsoup_3
     glib-networking # TLS inside the webview
+    # rustPlatform.cargoSetupHook forces aws-lc-sys onto the system AWS-LC;
+    # without this the build script probes OpenSSL first and gives up.
+    aws-lc
     openssl # reqwest, via default-tls
     libayatana-appindicator # tray-icon feature
     librsvg
@@ -83,8 +127,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # The updater must not reach upstream. Emptying the endpoint list keeps the
     # plugin's config deserialisable (removing the key entirely makes the plugin
     # panic at startup) while leaving it with nowhere to download from — its
-    # self-update would write into the store, which cannot work. Updates go
-    # through nix-update.
+    # self-update would write into the store, which cannot work.
     jq '
       .build.beforeBuildCommand = "pnpm run build"
       | .plugins.updater.endpoints = []
@@ -102,14 +145,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   # cargo-tauri.hook installs $targetDir/bundle/deb/*/data/usr into $out itself.
-  # Only the product name is left to fix: the bundle calls it "DashBeam".
+  # The desktop app must not take the standard command from the CLI.
   postInstall = ''
     if [ -e $out/bin/DashBeam ]; then
-      mv $out/bin/DashBeam $out/bin/dashbeam
+      mv $out/bin/DashBeam $out/bin/dashbeam-gui
     fi
     if [ -e $out/share/applications/DashBeam.desktop ]; then
       substituteInPlace $out/share/applications/DashBeam.desktop \
-        --replace-fail "Exec=DashBeam" "Exec=dashbeam" \
+        --replace-fail "Exec=DashBeam" "Exec=dashbeam-gui" \
         --replace-fail "Icon=DashBeam" "Icon=dashbeam"
       mv $out/share/applications/DashBeam.desktop $out/share/applications/dashbeam.desktop
     fi
@@ -123,15 +166,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The test suite starts real child processes and dials real iroh relays.
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    cli = dashbeam-cli;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=v?([0-9].*)"
+        "--subpackage"
+        "cli"
+      ];
+    };
+  };
 
-  meta = {
-    description = "P2P file transfer with NAT hole punching, built on iroh";
-    homepage = "https://github.com/tonyantony300/dashbeam";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ myul ];
-    mainProgram = "dashbeam";
-    platforms = lib.platforms.linux;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  meta = commonMeta // {
+    description = "P2P file transfer desktop app with NAT hole punching";
+    mainProgram = "dashbeam-gui";
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0d8728ce4ce..9b0f56012483 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8301,6 +8301,8 @@ with pkgs;
     haskell.lib.compose.justStaticExecutables haskellPackages.darcs
   );
 
+  dashbeam-cli = dashbeam.cli;
+
   datadog-agent = callPackage ../tools/networking/dd-agent/datadog-agent.nix {
     pythonPackages = datadog-integrations-core { };
   };
