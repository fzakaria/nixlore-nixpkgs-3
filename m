From: "yeetologist" <71173561+yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misterdownloadmanager: init at 0.6.1
Date: Fri, 25 Dec 2026 15:06:25 +0000
Message-ID: <607250.patch.b9e5d7854903@nixpkgs.nixlore.dev>
In-Reply-To: <607250@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250/commits/b9e5d7854903575d5bf2a20ba5d95933eb55d262
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225150625.gmk6LC3vorThdIh4HE5Lc-yx5qo7sef-A9jEbTBtq9A@z>

Assisted-by: T3 Code (Gemini 4 Neon)
---
 .../mi/misterdownloadmanager/package.nix      | 180 ++++++++++++++++++
 1 file changed, 180 insertions(+)
 create mode 100644 pkgs/by-name/mi/misterdownloadmanager/package.nix

diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
new file mode 100644
index 000000000000..3837c987564a
--- /dev/null
+++ b/pkgs/by-name/mi/misterdownloadmanager/package.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  copyDesktopItems,
+  imagemagick,
+  makeDesktopItem,
+  makeWrapper,
+  perl,
+  pkg-config,
+  aws-lc,
+  alsa-utils,
+  ffmpeg,
+  fontconfig,
+  glib,
+  gsettings-desktop-schemas,
+  libglvnd,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxxf86vm,
+  pulseaudio,
+  systemd,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  dlopenLibs = [
+    libglvnd
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxxf86vm
+    wayland
+    vulkan-loader
+  ];
+
+  runtimeTools = [
+    alsa-utils
+    ffmpeg
+    fontconfig
+    glib
+    pulseaudio
+    systemd
+    xdg-utils
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "misterdownloadmanager";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "anefzaoui";
+    repo = "misterdownloadmanager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gkg4uNnQ7q0V7jtV/kG6fTowvBcS9koZmLYXpM/1bWM=";
+  };
+
+  cargoHash = lib.fakeHash;
+
+  cargoBuildFlags = [
+    "-p"
+    "mdm-app"
+    "-p"
+    "mdm-nmhost"
+    "-p"
+    "mdm-cli"
+    "-p"
+    "mdm-mcp"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    imagemagick
+    makeWrapper
+    perl
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  postPatch = ''
+    # Prevent in-place self-updates for Nix store binaries.
+    substituteInPlace crates/tools/src/update.rs \
+      --replace-fail '    let Some(path) = exe.to_str() else {' \
+        '    if exe.starts_with("/nix/store/") {
+            return Install::System;
+        }
+        let Some(path) = exe.to_str() else {'
+
+    # Prefer the wrapper path for autostart entries so they inherit the wrapped environment.
+    substituteInPlace crates/app/src/unix.rs \
+      --replace-fail '    std::env::var_os("APPIMAGE")
+            .map(PathBuf::from)
+            .or_else(|| std::env::current_exe().ok().map(present))' \
+        '    std::env::var_os("MDM_PROGRAM")
+            .map(PathBuf::from)
+            .or_else(|| std::env::var_os("APPIMAGE").map(PathBuf::from))
+            .or_else(|| std::env::current_exe().ok().map(present))'
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "misterdownloadmanager";
+      desktopName = "Mister Download Manager";
+      comment = "Download manager";
+      exec = "misterdownloadmanager %U";
+      icon = "misterdownloadmanager";
+      startupWMClass = "misterdownloadmanager";
+      categories = [
+        "Network"
+        "FileTransfer"
+      ];
+      mimeTypes = [
+        "x-scheme-handler/magnet"
+        "application/x-bittorrent"
+      ];
+      keywords = [
+        "mdm"
+        "idm"
+        "download manager"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 "art/Mister Download Manager.png" "$TMPDIR/mdm-icon.png"
+    install -d $out/share/icons/hicolor/256x256/apps
+    magick "$TMPDIR/mdm-icon.png" -resize 256x256 \
+      $out/share/icons/hicolor/256x256/apps/misterdownloadmanager.png
+
+    install -Dm644 crates/app/assets/icons/app/mdm-symbolic.svg \
+      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg
+
+    wrapProgram $out/bin/misterdownloadmanager \
+      --set MDM_PROGRAM $out/bin/misterdownloadmanager \
+      --suffix PATH : ${lib.makeBinPath runtimeTools} \
+      --suffix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath dlopenLibs} $out/bin/.misterdownloadmanager-wrapped
+  '';
+
+  # Upstream tests spawn local HTTP/FTP lab servers and exercise the GUI CLI.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/misterdownloadmanager-cli";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Download manager with torrents, video downloads, and browser integration";
+    homepage = "https://misterdownloadmanager.com";
+    changelog = "https://github.com/anefzaoui/misterdownloadmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yeetologist ];
+    mainProgram = "misterdownloadmanager";
+    platforms = lib.platforms.linux;
+  };
+})
