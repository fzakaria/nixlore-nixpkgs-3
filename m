From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nori, nori-cli: init at 1.3.5
Date: Mon, 09 Nov 2026 19:16:52 +0000
Message-ID: <585652.patch.9c81d9c99929@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/9c81d9c99929a51fe54b36d1f50f0e678a5a9286
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/no/nori-cli/package.nix | 131 +++++++++++++++++
 pkgs/by-name/no/nori/package.nix     | 208 +++++++++++++++++++++++++++
 2 files changed, 339 insertions(+)
 create mode 100644 pkgs/by-name/no/nori-cli/package.nix
 create mode 100644 pkgs/by-name/no/nori/package.nix

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
new file mode 100644
index 000000000000..5b00d26f9dda
--- /dev/null
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  alsa-lib,
+  dbus,
+  glib,
+  glib-networking,
+  gtk3,
+  libpulseaudio,
+  libsoup_3,
+  libx11,
+  sqlite,
+  webkitgtk_4_1,
+  xdg-utils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "nori-cli";
+  version = "1.3.5";
+
+  src = fetchFromGitHub {
+    owner = "norifm";
+    repo = "nori";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-1Qyk6d/5Ty4Dbx/kFbUcY+x6nC4ZKmeVz6uUK7PFI/g=";
+  };
+
+  cargoHash = "sha256-2LelbqpBAwLy9ZLURrrHgS6lBrQuY+fgmAGfd5vR6cc=";
+
+  cargoBuildFlags = [
+    "--package"
+    "nori-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    sqlite
+    alsa-lib
+    dbus
+    glib
+    glib-networking
+    gtk3
+    libsoup_3
+    libx11
+    webkitgtk_4_1
+  ];
+
+  env = {
+    # Upstream's .cargo/config.toml sets rustc-wrapper = "sccache", which is not available in the build sandbox.
+    RUSTC_WRAPPER = "";
+    # Nix builds are one-shot, so incremental compilation artifacts are not reused.
+    CARGO_INCREMENTAL = "0";
+  };
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}
+      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    )
+  '';
+
+  # Some upstream workspace tests build a plugin fixture for wasm32-wasip2, which
+  # nixpkgs' rustc does not target. Run this package's tests without those fixtures.
+  cargoTestFlags = [
+    "--package"
+    "nori-cli"
+  ];
+  checkFlags = [
+    "--skip"
+    "a_plugin_says_what_it_is_before_it_is_installed"
+    "--skip"
+    "a_plugins_action_ends_a_songs_menu"
+    "--skip"
+    "a_plugins_lines_show_in_the_player"
+    "--skip"
+    "the_kind_chosen_reaches_its_form"
+    "--skip"
+    "nothing_to_ask_adds_at_once"
+    "--skip"
+    "the_account_pages_keys_say_how_it_goes_on"
+    "--skip"
+    "the_first_screen_lists_offers_quietly"
+    "--skip"
+    "a_repo_failing_leaves_the_kinds"
+    "--skip"
+    "choosing_an_offer_installs_or_turns_it_on"
+    "--skip"
+    "the_welcome_picks_where_the_music_is"
+    "--skip"
+    "one_source_picked_signs_in_on_its_form"
+    "--skip"
+    "several_sources_sign_in_from_a_list"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    output="$("$out/bin/nori-cli" --help 2>&1 || true)"
+    grep -q "usage: nori-cli" <<< "$output"
+    runHook postInstallCheck
+  '';
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/nori-cli/LICENSE"
+  '';
+
+  meta = {
+    description = "Terminal music player for Navidrome, Subsonic, YouTube Music, SoundCloud and local files";
+    homepage = "https://norifm.com";
+    changelog = "https://github.com/norifm/nori/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      juanqp07
+      toasteruwu
+    ];
+    mainProgram = "nori-cli";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
new file mode 100644
index 000000000000..be6de2add818
--- /dev/null
+++ b/pkgs/by-name/no/nori/package.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchurl,
+  linkFarm,
+  makeFontsConf,
+  pkg-config,
+  nasm,
+  wrapGAppsHook3,
+  desktop-file-utils,
+  dejavu_fonts,
+  alsa-lib,
+  dbus,
+  fontconfig,
+  freetype,
+  glib,
+  glib-networking,
+  gtk3,
+  libGL,
+  libpulseaudio,
+  libsoup_3,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  sqlite,
+  vulkan-loader,
+  wayland,
+  webkitgtk_4_1,
+  xdg-utils,
+}:
+
+let
+  skiaVersion = "0.157.0";
+  skiaBinaries = {
+    "x86_64-linux" = {
+      key = "30669978c3f39a73e8a7-x86_64-unknown-linux-gnu-ganesh-gl-jpegd-jpege-pdf-vulkan";
+      hash = "sha256-bj28Ad1yXTFZhRPySj60zdFh6vdTDTVYOfREfwH5T7w=";
+    };
+    "aarch64-linux" = {
+      key = "30669978c3f39a73e8a7-aarch64-unknown-linux-gnu-ganesh-gl-jpegd-jpege-pdf-vulkan";
+      hash = "sha256-l4Z79a68LFGXGZ218TVqdtQguCG+F3aj5ftpUQsWk/c=";
+    };
+  };
+
+  skia =
+    skiaBinaries.${stdenv.hostPlatform.system}
+      or (throw "nori has no prebuilt Skia archive for ${stdenv.hostPlatform.system}");
+
+  skiaTarball = fetchurl {
+    url = "https://github.com/rust-skia/skia-binaries/releases/download/${skiaVersion}/skia-binaries-${skia.key}.tar.gz";
+    inherit (skia) hash;
+  };
+
+  skiaBinariesDir = linkFarm "nori-skia-binaries" [
+    {
+      name = "skia-binaries-${skia.key}.tar.gz";
+      path = skiaTarball;
+    }
+  ];
+
+  runtimeLibs = [
+    alsa-lib
+    fontconfig
+    freetype
+    libGL
+    libpulseaudio
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
+    wayland
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "nori";
+  version = "1.3.5";
+
+  src = fetchFromGitHub {
+    owner = "norifm";
+    repo = "nori";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-1Qyk6d/5Ty4Dbx/kFbUcY+x6nC4ZKmeVz6uUK7PFI/g=";
+  };
+
+  cargoHash = "sha256-2LelbqpBAwLy9ZLURrrHgS6lBrQuY+fgmAGfd5vR6cc=";
+
+  cargoBuildFlags = [
+    "--package"
+    "nori-desktop"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    nasm
+  ];
+
+  buildInputs = [
+    sqlite
+    alsa-lib
+    dbus
+    fontconfig
+    freetype
+    glib
+    glib-networking
+    gtk3
+    libGL
+    libsoup_3
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
+    wayland
+    webkitgtk_4_1
+  ];
+
+  env = {
+    # Upstream's .cargo/config.toml sets rustc-wrapper = "sccache", which is not available in the build sandbox.
+    RUSTC_WRAPPER = "";
+    # Nix builds are one-shot, so incremental compilation artifacts are not reused.
+    CARGO_INCREMENTAL = "0";
+    # Prebuilt Skia archives are supplied from the pinned local download.
+    SKIA_BINARIES_URL = "file://${skiaBinariesDir}/skia-binaries-{key}.tar.gz";
+  };
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/nori/LICENSE"
+    install -Dm644 packaging/linux/com.norifm.nori.desktop \
+      "$out/share/applications/com.norifm.nori.desktop"
+    substituteInPlace "$out/share/applications/com.norifm.nori.desktop" \
+      --replace-fail 'Exec=nori-desktop' 'Exec=nori'
+    install -Dm644 packaging/linux/com.norifm.nori.metainfo.xml \
+      "$out/share/metainfo/com.norifm.nori.metainfo.xml"
+    install -Dm644 packaging/linux/com.norifm.nori.png \
+      "$out/share/icons/hicolor/512x512/apps/com.norifm.nori.png"
+    ln -s nori-desktop "$out/bin/nori"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs}
+      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    )
+  '';
+
+  # Upstream only emits the Slint debug info used by its ElementHandle tests when
+  # the build script runs with PROFILE=debug.
+  checkType = "debug";
+
+  # Tests lay out text through fontconfig, which has no system fonts in the sandbox.
+  preCheck = ''
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ dejavu_fonts.minimal ]; }}
+  '';
+
+  # Some upstream workspace tests build a plugin fixture for wasm32-wasip2, which
+  # nixpkgs' rustc does not target. Run this package's tests without those fixtures.
+  cargoTestFlags = [
+    "--package"
+    "nori-desktop"
+  ];
+  checkFlags = [
+    "--skip"
+    "a_plugins_menu_actions_and_device_rows_come_from_its_manifest"
+    "--skip"
+    "an_active_provider_chooses_its_kind"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ desktop-file-utils ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    output="$("$out/bin/nori-desktop" --help 2>&1 || true)"
+    grep -q "usage: nori-desktop" <<< "$output"
+    desktop-file-validate "$out/share/applications/com.norifm.nori.desktop"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Desktop music player for Navidrome, Subsonic, YouTube Music, SoundCloud and local files";
+    homepage = "https://norifm.com";
+    changelog = "https://github.com/norifm/nori/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      juanqp07
+      toasteruwu
+    ];
+    mainProgram = "nori";
+    platforms = builtins.attrNames skiaBinaries;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource # Nori is compiled from its Rust source.
+      binaryNativeCode # Skia is fetched as a prebuilt native archive.
+    ];
+  };
+})
