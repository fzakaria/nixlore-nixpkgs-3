From: "al1h3n" <lolihan1ai9595+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] horizon-launcher-unwrapped, horizon-launcher: init at 0.2.109
Date: Mon, 14 Dec 2026 17:43:31 +0000
Message-ID: <602406.patch.881ab167c642@nixpkgs.nixlore.dev>
In-Reply-To: <602406@nixpkgs.nixlore.dev>
References: <602406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602406/commits/881ab167c64296f9f8cf0efda29c8ff9204aa3fe
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ho/horizon-launcher-unwrapped/package.nix | 100 ++++++++++++++++++
 pkgs/by-name/ho/horizon-launcher/package.nix  |  98 +++++++++++++++++
 2 files changed, 198 insertions(+)
 create mode 100644 pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ho/horizon-launcher/package.nix

diff --git a/pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix b/pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix
new file mode 100644
index 000000000000..fefc0879310b
--- /dev/null
+++ b/pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  fontconfig,
+  freetype,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  udev,
+  vulkan-loader,
+  wayland,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "horizon-launcher-unwrapped";
+  version = "0.2.109";
+
+  src = fetchFromGitHub {
+    owner = "horizon-rust";
+    repo = "horizon";
+    tag = "launcher@${finalAttrs.version}";
+    hash = "sha256-2zNEth+uompk8LiirrQgumAMOwumMzzFkSyoE0RZCCU=";
+  };
+
+  # The launcher is its own Cargo workspace inside the game's repository and
+  # depends on crates from ../crates by path.
+  cargoRoot = "launcher";
+  buildAndTestSubdir = "launcher";
+  cargoHash = "sha256-1vQAE/6eWh0nUghMjUboQ8vKmAeZSs09jfxzpfadDIw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    alsa-lib
+    fontconfig
+    freetype
+    libx11
+    libxcb
+    libxkbcommon
+    udev
+    vulkan-loader
+    wayland
+  ];
+
+  env = {
+    # Upstream's release workflow stamps the version from the tag; Cargo.toml
+    # stays at 0.2.0. Without these the launcher reports 0.2.0 and always
+    # believes an update is pending.
+    HORIZON_LAUNCHER_VERSION = finalAttrs.version;
+    HORIZON_LAUNCHER_TAG = "launcher@${finalAttrs.version}";
+  };
+
+  # GPUI (wgpu, winit) opens these with dlopen, so the linker never records them.
+  postFixup = ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        libxcb
+        libxcursor
+        libxi
+        libxkbcommon
+        libxrandr
+        vulkan-loader
+        wayland
+      ]
+    } $out/bin/horizon-launcher
+  '';
+
+  # The test suite spawns the launcher with fresh homes, needs network access
+  # and a GPU-backed window for the GPUI layout tests.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=launcher@(.*)" ];
+  };
+
+  meta = {
+    description = "Launcher for Horizon, Minecraft: Java Edition rewritten in Rust (without FHS environment)";
+    homepage = "https://playhorizon.dev";
+    downloadPage = "https://github.com/horizon-rust/horizon/releases";
+    changelog = "https://github.com/horizon-rust/horizon/releases/tag/launcher@${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ al1h3n ];
+    mainProgram = "horizon-launcher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
new file mode 100644
index 000000000000..9e1ab3ba0324
--- /dev/null
+++ b/pkgs/by-name/ho/horizon-launcher/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildFHSEnv,
+  makeDesktopItem,
+  horizon-launcher-unwrapped,
+
+  extraPkgs ? pkgs: [ ],
+  extraProfile ? "",
+}:
+
+let
+  unwrapped = horizon-launcher-unwrapped;
+
+  desktopItem = makeDesktopItem {
+    name = "horizon-launcher";
+    desktopName = "Horizon";
+    genericName = "Game launcher";
+    comment = "Install, prepare and play Horizon, Minecraft: Java Edition rewritten in Rust";
+    exec = "horizon-launcher";
+    icon = "horizon";
+    categories = [ "Game" ];
+    startupWMClass = "horizon-launcher";
+  };
+in
+# The launcher downloads prebuilt game binaries and a Java runtime, and builds
+# native mods with a downloaded Rust toolchain plus the system C compiler and
+# pkg-config. All of these expect a conventional FHS layout.
+buildFHSEnv {
+  pname = "horizon-launcher";
+  inherit (unwrapped) version;
+
+  targetPkgs =
+    pkgs:
+    with pkgs;
+    [
+      # Windowing, graphics, Vulkan, Wayland, X11
+      vulkan-loader
+      libglvnd
+      wayland
+      libxkbcommon
+      libx11
+      libxcb
+      libxcursor
+      libxext
+      libxi
+      libxrandr
+      libxrender
+      libxxf86vm
+
+      # Audio, controllers, and their headers for native mod builds
+      udev
+      udev.dev
+      alsa-lib
+      alsa-lib.dev
+
+      # Desktop integration, fonts, keyring
+      fontconfig
+      freetype
+      dbus
+      xdg-utils
+      procps
+
+      # Mojang's Java runtime
+      zlib
+      libxtst
+
+      gamemode
+
+      # Native mod builds
+      gcc
+      glibc.dev
+      pkg-config
+    ]
+    ++ extraPkgs pkgs;
+
+  runScript = lib.getExe unwrapped;
+
+  profile = ''
+    # nixpkgs owns updates; the launcher already detects /nix/store, this makes it explicit.
+    export HORIZON_LAUNCHER_NO_SELF_UPDATE=1
+    # Shortcuts the launcher writes should call the stable PATH name, not a store path.
+    export HORIZON_LAUNCHER_DESKTOP_EXEC="''${HORIZON_LAUNCHER_DESKTOP_EXEC:-horizon-launcher}"
+    export PKG_CONFIG_PATH="/usr/lib/pkgconfig:/usr/share/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
+  ''
+  + extraProfile;
+
+  extraInstallCommands = ''
+    install -Dm444 ${desktopItem}/share/applications/horizon-launcher.desktop -t $out/share/applications
+    mkdir -p $out/share/icons
+    cp -r ${unwrapped.src}/packaging/icons/hicolor $out/share/icons/
+  '';
+
+  passthru = { inherit unwrapped; };
+
+  meta = unwrapped.meta // {
+    description = "Launcher for Horizon, Minecraft: Java Edition rewritten in Rust";
+  };
+}
