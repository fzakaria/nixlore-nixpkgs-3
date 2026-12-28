From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsynapsed: init at v0.6.0
Date: Mon, 28 Dec 2026 22:09:00 +0000
Message-ID: <608687.patch.0c580ba4caa7@nixpkgs.nixlore.dev>
In-Reply-To: <608687@nixpkgs.nixlore.dev>
References: <608687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608687/commits/0c580ba4caa7c8a655a52ab829d2ec1a9a93aebd
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialise package for UnSynapsed at v0.6.0

- Verified it run
- Needs a NixOS module to easily define required udev rules

Assisted-by: DeepSeek Harness 0.2.3-alpha.4 (deepseek-flash)
---
 pkgs/by-name/un/unsynapsed/package.nix | 136 +++++++++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/un/unsynapsed/package.nix

diff --git a/pkgs/by-name/un/unsynapsed/package.nix b/pkgs/by-name/un/unsynapsed/package.nix
new file mode 100644
index 000000000000..576ed6a38316
--- /dev/null
+++ b/pkgs/by-name/un/unsynapsed/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  pkg-config,
+  copyDesktopItems,
+  makeDesktopItem,
+  libGL,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxcb,
+  pipewire,
+  sqlite,
+  runCommand,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  runtimeLibs = [
+    libGL
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    libxrender
+    libxcb
+    pipewire
+  ];
+  runtimeLibPath = lib.makeLibraryPath runtimeLibs;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "unsynapsed";
+  version = "0.6.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "remesis";
+    repo = "UnSynapsed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DzYEbrujDv0W4H5/pRMA2TO5mQvXE7hGi8J1wbY6RaA=";
+  };
+
+  cargoHash = "sha256-IUqdlc8U7kDrCZ9TEjgtOjDOOX+cTAQdIM63wN7Oo9k=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  # Most of these are loaded with dlopen at runtime, so they need an explicit
+  # RPATH in addition to being present in the closure.
+  buildInputs = runtimeLibs ++ [ sqlite ];
+
+  # NOTE: This validates real runtime linking
+  preCheck = ''
+    export LD_LIBRARY_PATH=${runtimeLibPath}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
+  '';
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  postInstall = ''
+    install -Dm644 LICENSE $out/share/licenses/${finalAttrs.pname}/LICENSE
+    install -Dm644 assets/sidewinder.png $out/share/icons/hicolor/256x256/apps/unsynapsed.png
+
+    mkdir -p $out/lib/udev/rules.d
+    install -m644 devices/*-unsynapsed-*.rules $out/lib/udev/rules.d/
+
+    docdir=$out/share/doc/${finalAttrs.pname}
+    for file in \
+      README.md \
+      CONTRIBUTING.md \
+      assets/unicode-license.txt \
+      assets/languages/flags/LICENSE.md \
+      assets/languages/fonts/OFL.txt \
+      assets/devices/README.md \
+      assets/audio/README.md \
+      integrations/wayland/README.md
+    do
+      install -Dm644 "$file" "$docdir/$file"
+    done
+    cp -r docs "$docdir/"
+    mkdir -p "$docdir/devices"
+    install -m644 devices/*-unsynapsed-*.rules "$docdir/devices/"
+  '';
+
+  postFixup = ''
+    patchelf $out/bin/UnSynapsed --add-rpath ${runtimeLibPath}
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      # NOTE: Wayland clients expect the APP_ID match the name of the desktop file.
+      name = "io.github.remesis.UnSynapsed";
+      desktopName = "UnSynapsed";
+
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+
+      icon = "unsynapsed";
+      categories = [
+        "Settings"
+        "HardwareSettings"
+      ];
+      terminal = false;
+    })
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.catalog = runCommand "${finalAttrs.pname}-catalog-test" { } ''
+      export HOME=$TMPDIR
+      ${finalAttrs.finalPackage}/bin/UnSynapsed --catalog > $out
+      test -s $out
+    '';
+  };
+
+  meta = {
+    description = "Offline control panel for Razer devices";
+    homepage = "https://github.com/remesis/UnSynapsed";
+    changelog = "https://github.com/remesis/UnSynapsed/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Dietr1ch ];
+    mainProgram = "UnSynapsed";
+    platforms = lib.platforms.linux;
+  };
+})
