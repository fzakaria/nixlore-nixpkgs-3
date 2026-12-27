From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdcc: init at 0.4.2
Date: Sun, 27 Dec 2026 22:59:39 +0000
Message-ID: <608261.patch.86bb60298780@nixpkgs.nixlore.dev>
In-Reply-To: <608261@nixpkgs.nixlore.dev>
References: <608261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608261/commits/86bb6029878035b7f501e030d0c5d4f98099847e
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdcc/package.nix | 106 +++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/bd/bdcc/package.nix

diff --git a/pkgs/by-name/bd/bdcc/package.nix b/pkgs/by-name/bd/bdcc/package.nix
new file mode 100644
index 000000000000..65a3d503a9c8
--- /dev/null
+++ b/pkgs/by-name/bd/bdcc/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  copyDesktopItems,
+  godot3-export-templates,
+  godot3-headless,
+  libpulseaudio,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  nix-update-script,
+  udev,
+  writableTmpDirAsHomeHook,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bdcc";
+  version = "0.4.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Alexofp";
+    repo = "BDCC";
+    tag = finalAttrs.version;
+    hash = "sha256-4vKp2xW2fGxNjIARitROF4f9VCQhp9s+JRV8lxoLY6o=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    godot3-headless
+    makeBinaryWrapper
+    writableTmpDirAsHomeHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    godot3-headless --path . --export-pack "Linux/X11" "$TMPDIR/bdcc.pck"
+    test -s "$TMPDIR/bdcc.pck"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "$TMPDIR/bdcc.pck" "$out/share/bdcc/bdcc.pck"
+    install -Dm644 icon.png "$out/share/icons/hicolor/64x64/apps/bdcc.png"
+
+    templates=("${godot3-export-templates}"/share/godot/templates/*/*_release)
+    if (( ''${#templates[@]} != 1 )) || [[ ! -x ''${templates[0]} ]]; then
+      echo "error: expected exactly one executable release template, found: ''${templates[*]}" >&2
+      exit 1
+    fi
+
+    install -Dm755 "''${templates[0]}" "$out/libexec/bdcc/bdcc"
+
+    makeWrapper "$out/libexec/bdcc/bdcc" "$out/bin/bdcc" \
+      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+      --add-flag --main-pack \
+      --add-flag "$out/share/bdcc/bdcc.pck"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # godot3-export-templates skips runtimeDependencies patching, so add dlopen'd libs to RUNPATH
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        alsa-lib
+        libpulseaudio
+        udev
+      ]
+    }" "$out/libexec/bdcc/bdcc"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "bdcc";
+      desktopName = "Broken Dreams Correctional Center";
+      comment = finalAttrs.meta.description;
+      exec = "bdcc";
+      icon = "bdcc";
+      categories = [
+        "Game"
+        "RolePlaying"
+      ];
+      terminal = false;
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text-based RPG set in a space prison with adult themes";
+    homepage = "https://github.com/Alexofp/BDCC";
+    changelog = "https://github.com/Alexofp/BDCC/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ irgendeinwer ];
+    mainProgram = "bdcc";
+    platforms = godot3-export-templates.meta.platforms;
+  };
+})
