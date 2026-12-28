From: "Manoj Manivannan" <manojm18@live.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailremote: init at 2.5.1
Date: Mon, 28 Dec 2026 19:12:43 +0000
Message-ID: <608618.patch.8d589cbda244@nixpkgs.nixlore.dev>
In-Reply-To: <608618@nixpkgs.nixlore.dev>
References: <608618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608618/commits/8d589cbda2441f5433dff14f53b435f7c0ff5ff6
X-GitHub-Login: manojmanivannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (deepseek-v4.1-flash)
Co-Authored-By: Claude Code <noreply@anthropic.com>
---
 pkgs/by-name/ta/tailremote/package.nix | 147 +++++++++++++++++++++++++
 1 file changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/ta/tailremote/package.nix

diff --git a/pkgs/by-name/ta/tailremote/package.nix b/pkgs/by-name/ta/tailremote/package.nix
new file mode 100644
index 000000000000..73c6cf614d16
--- /dev/null
+++ b/pkgs/by-name/ta/tailremote/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  pkg-config,
+  fetchFromGitHub,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+  libdrm,
+  openssl,
+  pipewire,
+  systemd,
+  libei,
+  pam,
+  makeWrapper,
+  # dlopen()ed at runtime
+  cairo,
+  pango,
+  glib,
+  libxkbcommon,
+  curl,
+  libva-minimal,
+  x264,
+  openh264,
+  wl-clipboard,
+  libnotify,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tailremote";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "LewisOrton";
+    repo = "tailremote";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r12cGO6ju5S2a7cC3HIcKVmNIO1zWyftm019LPb5v6U=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libdrm
+    openssl
+    pipewire
+    systemd
+    libei
+    pam
+  ];
+
+  # The Linux host is built from the linux/ subdirectory; it pulls in the
+  # sibling tailrtc/ and shared/ trees via add_subdirectory().
+  cmakeDir = "../linux";
+
+  cmakeFlags = [
+    "-DTAILREMOTE_VERSION=${finalAttrs.version}"
+    "-DBUILD_TESTING=OFF"
+    # The build uses LTO, which needs the plugin-aware gcc wrappers for
+    # archiving rather than the plain binutils ar/ranlib.
+    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
+    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
+  ];
+
+  postPatch = ''
+    # Make the static web assets discoverable from the Nix store.
+    substituteInPlace linux/src/main.c \
+      --replace-fail '"/usr/local/share/tailremote/web",' \
+        '"${placeholder "out"}/share/tailremote/web",'
+  '';
+
+  # Upstream's CMake project has no install() rules.
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 tailremote $out/bin/tailremote
+
+    install -Dm644 ${finalAttrs.src}/linux/packaging/tailremote-host.service \
+      $out/lib/systemd/user/tailremote-host.service
+    install -Dm644 ${finalAttrs.src}/linux/packaging/tailremote.desktop \
+      $out/share/applications/tailremote.desktop
+    install -Dm755 ${finalAttrs.src}/linux/packaging/waybar-tailremote.sh \
+      $out/share/tailremote/waybar-tailremote.sh
+
+    mkdir -p $out/share/tailremote/web
+    cp -r ${finalAttrs.src}/web/. $out/share/tailremote/web/
+    install -Dm644 ${finalAttrs.src}/web/icon.svg \
+      $out/share/icons/hicolor/scalable/apps/tailremote.svg
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/lib/systemd/user/tailremote-host.service \
+      --replace-fail '/usr/bin/tailremote' "$out/bin/tailremote"
+    substituteInPlace $out/share/applications/tailremote.desktop \
+      --replace-fail '/usr/bin/tailremote' "$out/bin/tailremote"
+
+    wrapProgram $out/bin/tailremote \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          cairo
+          pango
+          glib
+          libxkbcommon
+          curl
+          libva-minimal
+          x264
+          openh264
+          pam
+        ]
+      } \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          wl-clipboard
+          libnotify
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Remote desktop host for Wayland and Tailscale";
+    longDescription = ''
+      TailRemote is a native, low-latency remote desktop host for Wayland
+      compositors (Hyprland, Sway, GNOME, KDE Plasma). It streams the screen
+      as hardware-accelerated HEVC/H.264 over WebRTC to any browser, using
+      Tailscale or a LAN/VPN connection.
+    '';
+    homepage = "https://tailremote.com";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.manojmanivannan ];
+    mainProgram = "tailremote";
+    platforms = lib.platforms.linux;
+  };
+})
