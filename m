From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] t3code: install Linux window capture resources
Date: Mon, 16 Nov 2026 19:10:39 +0000
Message-ID: <589125.patch.62cf95a44ce6@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/62cf95a44ce61058cdb26bfe1791622a5ffffb85
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
---
 pkgs/by-name/t3/t3code/capture-helper.nix | 47 +++++++++++++++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix      | 23 +++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/t3/t3code/capture-helper.nix

diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix
new file mode 100644
index 000000000000..8d4c105a2352
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/capture-helper.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  wayland,
+  dbus,
+  backend,
+  src,
+  version,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "t3code-${backend}-snap-shot";
+  inherit src version;
+
+  sourceRoot = "${src.name}/native/${backend}-snap-shot";
+  cargoHash =
+    {
+      kde = "sha256-ZbetrRAvnNLLS51IwR9xLb1NhnpFQB4J1ahn4CthJy0=";
+      hyprland = "sha256-oki1DAzUJ/8YIFhaJlw2wOukiQMcAaexdJqxDcFXFW4=";
+    }
+    .${backend};
+
+  nativeBuildInputs = lib.optionals (backend == "hyprland") [ pkg-config ];
+  buildInputs = lib.optionals (backend == "hyprland") [ wayland ];
+  nativeCheckInputs = lib.optionals (backend == "kde") [ dbus ];
+
+  postPatch = lib.optionalString (backend == "kde") ''
+    # The tests start a private bus; /etc/dbus-1 is absent in the sandbox.
+    substituteInPlace src/transport_tests.rs \
+      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
+
+  postInstall = lib.optionalString (backend == "hyprland") ''
+    # The protocol XML files contain the notices required for redistribution.
+    mkdir -p "$out/share/t3code/hyprland-capture"
+    cp -r protocols "$out/share/t3code/hyprland-capture/"
+  '';
+
+  meta = {
+    description = "Native ${backend} window capture helper for T3 Code";
+    homepage = "https://github.com/pingdotgg/t3code";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "t3-${backend}-snap-shot";
+  };
+}
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 7777fbba1cff..cdbaf29d0d98 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,5 +1,6 @@
 {
   autoPatchelfHook,
+  callPackage,
   cctools,
   copyDesktopItems,
   electron_44,
@@ -35,6 +36,13 @@ stdenv.mkDerivation (
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
     pnpm = pnpm_12;
+    captureHelpers = lib.genAttrs [ "kde" "hyprland" ] (
+      backend:
+      callPackage ./capture-helper.nix {
+        inherit backend;
+        inherit (finalAttrs) src version;
+      }
+    );
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
         "assets/prod/black-macos-1024.png"
@@ -186,6 +194,20 @@ stdenv.mkDerivation (
       install -Dm755 \
         native/browser-secret/build/${nodeArch}/t3-browser-secret \
         "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
+
+      # Shared Electron uses the unpackaged resource paths in DesktopSnapShot.
+      while IFS= read -r file; do
+        install -Dm444 "apps/desktop/gnome-extension/$file" \
+          "$out/libexec/t3code/apps/desktop/gnome-extension/$file"
+      done < <(jq -r '.files[]' apps/desktop/gnome-extension/bundle.json)
+
+      # The setup code rejects symlinks, including for bundled helpers.
+      install -Dm755 ${lib.getExe captureHelpers.kde} \
+        "$out/libexec/t3code/native/kde-snap-shot/target/release/t3-kde-snap-shot"
+      install -Dm755 ${lib.getExe captureHelpers.hyprland} \
+        "$out/libexec/t3code/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot"
+      cp -r ${captureHelpers.hyprland}/share/t3code/hyprland-capture/protocols \
+        "$out/libexec/t3code/native/hyprland-snap-shot/"
     ''
     + ''
 
@@ -268,6 +290,7 @@ stdenv.mkDerivation (
     ];
 
     passthru = {
+      inherit captureHelpers;
       updateScript = nix-update-script {
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
