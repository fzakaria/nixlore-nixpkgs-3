From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] ski: init at 0.4.1
Date: Sat, 31 Oct 2026 20:46:46 +0000
Message-ID: <581531.patch.419cac358c7e@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/419cac358c7e5ad26e2d1ef4a96d16541620bf12
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204646.rPyEn4YDlly8tYy982UorBybyG5QQsMoheeITyDNic8@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sk/ski/package.nix | 104 ++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/sk/ski/package.nix

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
new file mode 100644
index 000000000000..b8344639a587
--- /dev/null
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  patchelf,
+  makeWrapper,
+  libGL,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  vulkan-loader,
+  xdg-utils,
+  fontconfig,
+  gnutar,
+  p7zip,
+  ffmpeg-headless,
+  shared-mime-info,
+  nix-update-script,
+}:
+
+let
+  # Loaded with dlopen by winit, glow and wgpu
+  runtimeLibs = [
+    libGL
+    wayland
+    libxkbcommon
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    vulkan-loader
+  ];
+
+  # Programs Ski runs for opening files, archives and video thumbnails
+  runtimeTools = [
+    xdg-utils
+    fontconfig
+    gnutar
+    p7zip
+    ffmpeg-headless
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ski";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ilyamiro";
+    repo = "Ski";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NRBmTu64M+1YT0vVVaYgMWO9JVqCRsc7p+Sl1PyaeBQ=";
+  };
+
+  cargoHash = "sha256-amz6Yo//v8UUMmZJ6kFsjkk9nliuT3vE6A7p1zKmWJo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    patchelf
+    makeWrapper
+  ];
+
+  # The tests exercise the preview cache on disk, and the sandbox's HOME is read-only
+  preCheck = ''
+    export XDG_CACHE_HOME=$TMPDIR/cache
+  '';
+
+  postInstall = ''
+    install -Dm644 assets/ski.desktop $out/share/applications/ski.desktop
+    install -Dm644 assets/logo.svg $out/share/icons/hicolor/scalable/apps/ski.svg
+
+    install -Dm644 assets/ski.portal $out/share/xdg-desktop-portal/portals/ski.portal
+    for name in org.freedesktop.impl.portal.desktop.ski org.freedesktop.FileManager1; do
+      install -Dm644 assets/$name.service $out/share/dbus-1/services/$name.service
+      substituteInPlace $out/share/dbus-1/services/$name.service --replace-fail @out@ $out
+    done
+
+    wrapProgram $out/bin/ski \
+      --prefix PATH : ${lib.makeBinPath runtimeTools} \
+      --suffix XDG_DATA_DIRS : ${shared-mime-info}/share
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibs} $out/bin/.ski-wrapped
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Small, fast, keyboard-friendly file manager";
+    homepage = "https://github.com/ilyamiro/Ski";
+    changelog = "https://github.com/ilyamiro/Ski/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilyamiro ];
+    mainProgram = "ski";
+    platforms = lib.platforms.linux;
+  };
+})
