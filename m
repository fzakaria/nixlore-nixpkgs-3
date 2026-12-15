From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: init at 0.10.1
Date: Tue, 15 Dec 2026 09:07:24 +0000
Message-ID: <602699.patch.213d27bf72c4@nixpkgs.nixlore.dev>
In-Reply-To: <602699@nixpkgs.nixlore.dev>
References: <602699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602699/commits/213d27bf72c4af3a985e50df3fc6c41e7ccc1a6a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215090724.yD6cY79dMsUYd1evsMo3Gn_2ptbU-Rne6teLNVDYI9w@z>

---
 pkgs/by-name/ru/rusty-teams/package.nix | 192 ++++++++++++++++++++++++
 1 file changed, 192 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusty-teams/package.nix

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
new file mode 100644
index 000000000000..8602baa50c6c
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -0,0 +1,192 @@
+{
+  lib,
+  clangStdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchzip,
+  makeBinaryWrapper,
+  pkg-config,
+  alsa-lib,
+  aws-lc,
+  fontconfig,
+  freetype,
+  glib,
+  libGL,
+  libdrm,
+  libgbm,
+  libpulseaudio,
+  libva,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  mpv-unwrapped,
+  pipewire,
+  sqlite,
+  vulkan-loader,
+  wayland,
+  nix-update-script,
+}:
+
+let
+  # TODO: Switch back to nixpkgs' `livekit-libwebrtc` once
+  # it is updated to WebRTC >= M144. That will
+  # allow dropping these prebuilt archives, `sourceTypes.binaryNativeCode`, and the
+  # `clangStdenv` / `CC_<target>` / `CXX_<target>` override.
+  webrtcTag = "webrtc-89d790b";
+
+  libwebrtcSources = {
+    x86_64-linux = {
+      arch = "x64";
+      hash = "sha256-qsjhLygyCqIJrk0PMxoP2aoUdd3DPvtFtYrlIOBLpx0=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-NhYjT6W7Ae1VbrX3il2skUwr4u0MfXzJFf5CKloSI0M=";
+    };
+  };
+
+  libwebrtcSource =
+    libwebrtcSources.${clangStdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${clangStdenv.hostPlatform.system}");
+
+  libwebrtc = fetchzip {
+    url = "https://github.com/livekit/rust-sdks/releases/download/${webrtcTag}/webrtc-linux-${libwebrtcSource.arch}-release.zip";
+    inherit (libwebrtcSource) hash;
+  };
+
+  # Loaded via dlopen at runtime (windowing, WebRTC capture/audio/VA-API, libmpv video playback)
+  runtimeLibraries = [
+    alsa-lib
+    fontconfig
+    glib
+    libGL
+    libdrm
+    libgbm
+    libpulseaudio
+    libva
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    mpv-unwrapped
+    pipewire
+    vulkan-loader
+    wayland
+  ];
+in
+(rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
+  pname = "rusty-teams";
+  version = "0.10.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "danieldaeschle";
+    repo = "rusty-teams";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nfy9tb+8yzwCZyprZpNFsQfrTj8WcsFVnr/iH/1wg2I=";
+  };
+
+  cargoHash = "sha256-Z7Q/ROrZ7ngZ2Ljp0y11jnTEOB7HG2prm38XHoHnLLw=";
+
+  postPatch = ''
+    # Upstream hardcodes clang + mold in .cargo/config.toml, conflicting with nixpkgs' stdenv
+    rm .cargo/config.toml
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    freetype
+    sqlite
+  ]
+  ++ runtimeLibraries;
+
+  cargoBuildFlags = [
+    "-p"
+    "app"
+  ];
+
+  cargoTestFlags = [
+    "-p"
+    "app"
+  ];
+
+  # GPUI debug_bounds selectors are disabled in release builds (cfg!(debug_assertions)),
+  # so UI layout tests that query debug_bounds fail when checkType = "release".
+  checkFlags = [
+    "--skip=agents::agents_panel::tests::the_empty_state_wraps_in_a_narrow_panel"
+    "--skip=layout_guard::frames::"
+    "--skip=views::activity_panel::tests::row_sliding_under_a_resting_mouse_draws"
+    "--skip=views::adaptive_card::picture_layout_tests::"
+    "--skip=views::composer::tests::keys::ctrl_a_highlights_a_table_like_selected_text"
+    "--skip=views::composer::tests::keys::the_language_picker_in_the_header_sets_the_whole_code_block"
+    "--skip=views::popup_tooltip_tests::"
+    "--skip=views::shortcuts_dialog::tests::the_dialog_card_has_room_for_the_shortcut_rows"
+    "--skip=views::title_bar::tests::title_bar_controls_stay_out_of_the_caption"
+  ];
+
+  env =
+    let
+      ccTarget = builtins.replaceStrings [ "-" ] [ "_" ] clangStdenv.hostPlatform.rust.rustcTarget;
+    in
+    {
+      LK_CUSTOM_WEBRTC = libwebrtc;
+      # The prebuilt libwebrtc archive uses Chromium's hermetic libc++, which requires clang >= 21.
+      # cargoBuildHook exports HOST_CXX/CXX_<UPPER_TARGET> from the default gcc stdenv; cc-rs
+      # gives higher precedence to lowercase target-qualified CC_<target>/CXX_<target>.
+      "CC_${ccTarget}" = "${clangStdenv.cc}/bin/clang";
+      "CXX_${ccTarget}" = "${clangStdenv.cc}/bin/clang++";
+    };
+
+  postInstall = ''
+    install -Dm644 packaging/linux/rusty-teams.desktop -t $out/share/applications
+    mkdir -p $out/share/icons $out/share/metainfo
+    cp -r packaging/linux/hicolor $out/share/icons/
+    substitute packaging/linux/rusty-teams.metainfo.xml.in \
+      $out/share/metainfo/io.github.danieldaeschle.RustyTeams.metainfo.xml \
+      --replace-fail '@VERSION@' "${finalAttrs.version}" \
+      --replace-fail ' date="@DATE@"' ""
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibraries} $out/bin/teams
+    # Work around upstream's hide_system_color_emoji() replacing FONTCONFIG_FILE with a
+    # dirs-only config scanned from XDG_DATA_DIRS/HOME, which drops NixOS's /etc/fonts/conf.d
+    # system font directories and causes GPUI to panic when resolving fonts.
+    wrapProgram $out/bin/teams \
+      --set-default FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf"
+  '';
+
+  passthru = {
+    inherit libwebrtc;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast, native Microsoft Teams chat client";
+    homepage = "https://github.com/danieldaeschle/rusty-teams";
+    changelog = "https://github.com/danieldaeschle/rusty-teams/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "teams";
+    platforms = builtins.attrNames libwebrtcSources;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
