From: "bea4dev" <bea0224@outlook.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shojiwm: init at 1.0.0
Date: Tue, 29 Dec 2026 15:07:46 +0000
Message-ID: <608963.patch.21cfd24cd589@nixpkgs.nixlore.dev>
In-Reply-To: <608963@nixpkgs.nixlore.dev>
References: <608963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608963/commits/21cfd24cd589899edf676ce96627f6c22301f20c
X-GitHub-Login: bea4dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/sh/shojiwm/librusty_v8.nix |  20 ++++
 pkgs/by-name/sh/shojiwm/package.nix     | 150 ++++++++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 pkgs/by-name/sh/shojiwm/librusty_v8.nix
 create mode 100644 pkgs/by-name/sh/shojiwm/package.nix

diff --git a/pkgs/by-name/sh/shojiwm/librusty_v8.nix b/pkgs/by-name/sh/shojiwm/librusty_v8.nix
new file mode 100644
index 000000000000..85997aa068b2
--- /dev/null
+++ b/pkgs/by-name/sh/shojiwm/librusty_v8.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+fetchurl rec {
+  pname = "librusty_v8";
+  # Must be the version of the `v8` crate in ShojiWM's Cargo.lock
+  version = "142.2.0";
+  url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+  hash =
+    {
+      x86_64-linux = "sha256-xHmofo8wTNg88/TuC2pX2OHDRYtHncoSvSBnTV65o+0=";
+      aarch64-linux = "sha256-24q6wX8RTRX1tMGqgcz9/wN3Y+hWxM2SEuVrYhECyS8=";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "shojiwm: no prebuilt librusty_v8 for ${stdenv.hostPlatform.system}");
+  meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+}
diff --git a/pkgs/by-name/sh/shojiwm/package.nix b/pkgs/by-name/sh/shojiwm/package.nix
new file mode 100644
index 000000000000..c35a2f5ff8b3
--- /dev/null
+++ b/pkgs/by-name/sh/shojiwm/package.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  callPackage,
+  dbus,
+  fetchFromGitHub,
+  lcms2,
+  libdisplay-info,
+  libgbm,
+  libglvnd,
+  libinput,
+  librusty_v8 ? callPackage ./librusty_v8.nix { },
+  libxcb,
+  libxcb-cursor,
+  libxkbcommon,
+  makeBinaryWrapper,
+  nix-update-script,
+  pipewire,
+  pixman,
+  pkg-config,
+  rustPlatform,
+  seatd,
+  systemdLibs,
+  versionCheckHook,
+  wayland,
+  xwayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shojiwm";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "bea4dev";
+    repo = "ShojiWM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IPug8Ha/62VT8v+AuqvQ0rR41eiv1QRvvPUn0mLA8V8=";
+  };
+
+  cargoHash = "sha256-vnOAjobCdwbaRKc+PXZVUU1JRUzZxrwgV9KrIVOJ6zI=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    # An update of ShojiWM can need another librusty_v8
+    if ! grep -A1 '^name = "v8"$' Cargo.lock | grep -qF '"${librusty_v8.version}"'; then
+      echo "librusty_v8.nix does not match the v8 crate in Cargo.lock" >&2
+      exit 1
+    fi
+
+    substituteInPlace src/shojiwm/src/paths.rs \
+      --replace-fail /usr/lib/shojiwm "$out/lib/shojiwm"
+    substituteInPlace dist/{shojiwm-session,*.desktop,*.service} \
+      --replace-fail /usr/bin "$out/bin"
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    lcms2
+    libdisplay-info
+    libgbm
+    libinput
+    libxcb
+    libxcb-cursor
+    libxkbcommon
+    pipewire
+    pixman
+    seatd
+    systemdLibs # For libudev
+    wayland
+  ];
+
+  env.RUSTY_V8_ARCHIVE = librusty_v8;
+
+  cargoBuildFlags = [
+    # Not the test tools of the portal
+    "--bin=shoji_wm"
+    "--bin=xdg-desktop-portal-shojiwm"
+  ];
+
+  # The rendering tests need an EGL driver, which the sandbox does not have
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/lib/shojiwm/{packages,tools} $out/share/shojiwm
+    cp -r packages/shoji_wm $out/lib/shojiwm/packages/
+    cp tools/decoration-runtime.ts $out/lib/shojiwm/tools/
+    # Copied to ~/.config/shojiwm on the first start
+    cp -r packages/config $out/share/shojiwm/default-config
+
+    install -Dm755 dist/shojiwm-session -t $out/bin
+    install -Dm644 dist/shojiwm.desktop -t $out/share/wayland-sessions
+    install -Dm644 dist/shojiwm.portal -t $out/share/xdg-desktop-portal/portals
+    install -Dm644 dist/shojiwm-portals.conf -t $out/share/xdg-desktop-portal
+    install -Dm644 dist/org.freedesktop.impl.portal.desktop.shojiwm.service -t $out/share/dbus-1/services
+    install -Dm644 dist/xdg-desktop-portal-shojiwm.service -t $out/share/systemd/user
+  '';
+
+  postFixup = ''
+    # These libraries are loaded with dlopen()
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libglvnd
+        libxkbcommon
+        wayland
+      ]
+    } $out/bin/{shoji_wm,xdg-desktop-portal-shojiwm}
+
+    wrapProgram $out/bin/shoji_wm \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          dbus # For dbus-update-activation-environment
+          xwayland
+        ]
+      }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    providedSessions = [ "shojiwm" ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Wayland compositor scripted in TypeScript";
+    homepage = "https://github.com/bea4dev/ShojiWM";
+    changelog = "https://github.com/bea4dev/ShojiWM/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.mpl20 # The built-in xwayland-satellite
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # librusty_v8
+    ];
+    maintainers = with lib.maintainers; [ bea4dev ];
+    mainProgram = "shoji_wm";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
