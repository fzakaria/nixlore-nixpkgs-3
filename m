From: "Maximilien Naveau" <maximilien.naveau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trampoline: init at 5.0.0
Date: Fri, 06 Nov 2026 11:57:47 +0000
Message-ID: <583984.patch.62388425e2d1@nixpkgs.nixlore.dev>
In-Reply-To: <583984@nixpkgs.nixlore.dev>
References: <583984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583984/commits/62388425e2d179b8c3c5a2682f92ceaf03cf3a83
X-GitHub-Login: MaximilienNaveau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/tr/trampoline/package.nix | 112 +++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/tr/trampoline/package.nix

diff --git a/pkgs/by-name/tr/trampoline/package.nix b/pkgs/by-name/tr/trampoline/package.nix
new file mode 100644
index 000000000000..2efa15c63d1e
--- /dev/null
+++ b/pkgs/by-name/tr/trampoline/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  godot_4_7,
+  imagemagick,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+let
+  godot = godot_4_7;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "trampoline";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "MaximilienNaveau";
+    repo = "trampoline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qkgd7Rg6O9b2Gr45iyMtrg3p3WJZjPJFrYKYe+ymvOo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    godot
+    imagemagick
+    copyDesktopItems
+  ];
+
+  # Godot does not follow semver: build with the version the game is made for.
+  preConfigure = ''
+    godot_ver="${lib.versions.majorMinor godot.version}"
+    godot_expected=$(sed -n -E 's@config/features=PackedStringArray\("([0-9]+\.[0-9]+)".*@\1@p' project.godot)
+    [ "$godot_ver" == "$godot_expected" ] || {
+      echo "Expected Godot version: $godot_expected; found: $godot_ver" >&2
+      exit 1
+    }
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+
+    mkdir -p $HOME/.local/share/godot/
+    ln -s "${godot.export-template}"/share/godot/export_templates "$HOME"/.local/share/godot/
+    godot4 --headless --import --path .
+    mkdir -p build
+    godot4 --headless --export-release Linux ./build/trampoline
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 -t $out/libexec ./build/trampoline
+    install -D -m 644 -t $out/libexec ./build/trampoline.pck
+    # The icon at each size, so desktops pick one instead of shrinking the
+    # 512 px one on the fly (blurry in GNOME's dock).
+    for size in 16 24 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      magick ./assets/icon/desktop_icon.png -filter Lanczos -resize ''${size}x''${size} \
+        -unsharp 0x0.6+0.5+0 $out/share/icons/hicolor/''${size}x''${size}/apps/trampoline.png
+    done
+    install -d -m 755 $out/bin
+    ln -s $out/libexec/trampoline $out/bin/trampoline
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "trampoline";
+      exec = "trampoline";
+      icon = "trampoline";
+      desktopName = "Trampoline";
+      # The game window's WM_CLASS, so desktops match it to this entry.
+      startupWMClass = "trampoline";
+      comment = "Un jeu pour faire rebondir les mots";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "French word game: build 13 nine-letter words with two-faced letter tiles";
+    homepage = "https://github.com/MaximilienNaveau/trampoline";
+    changelog = "https://github.com/MaximilienNaveau/trampoline/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Only # the game
+      ofl # the fonts
+      mpl20 # the French dictionary
+      # the music, rendered from sampled instruments:
+      cc0 # bass, clarinet, flute, accordion
+      cc-by-30 # piano
+      cc-by-40 # concert hall impulse response
+    ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ maximiliennaveau ];
+    mainProgram = "trampoline";
+  };
+})
