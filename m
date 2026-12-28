From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-workspace-linux: init at 0.8.3
Date: Mon, 28 Dec 2026 20:12:21 +0000
Message-ID: <608644.patch.50b5d33811a8@nixpkgs.nixlore.dev>
In-Reply-To: <608644@nixpkgs.nixlore.dev>
References: <608644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608644/commits/50b5d33811a80a64b5af3312b83edfe653f9d2b4
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 .../ag/agent-workspace-linux/package.nix      | 117 ++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-workspace-linux/package.nix

diff --git a/pkgs/by-name/ag/agent-workspace-linux/package.nix b/pkgs/by-name/ag/agent-workspace-linux/package.nix
new file mode 100644
index 000000000000..806cb90486b4
--- /dev/null
+++ b/pkgs/by-name/ag/agent-workspace-linux/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  pkg-config,
+  fontconfig,
+  libxcb,
+  libxkbcommon,
+  at-spi2-core,
+  bash,
+  coreutils,
+  dbus,
+  imagemagick,
+  kdePackages,
+  libGL,
+  openbox,
+  util-linux,
+  vulkan-loader,
+  wayland,
+  wl-clipboard,
+  xauth,
+  xclip,
+  xdotool,
+  xdpyinfo,
+  xorg-server,
+  xprop,
+  xwayland,
+  xwininfo,
+}:
+
+let
+  x11Tools = [
+    bash
+    coreutils
+    dbus
+    imagemagick
+    openbox
+    util-linux
+    xauth
+    xclip
+    xdotool
+    xdpyinfo
+    xorg-server
+    xprop
+    xwininfo
+  ];
+  kwinTools = [
+    kdePackages.kwin
+    kdePackages.kservice
+    kdePackages.libkscreen
+    wl-clipboard
+    xwayland
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-workspace-linux";
+  version = "0.8.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "agent-sh";
+    repo = "agent-workspace-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-85aJLrQsUcEwF/wLtzyI5bRYP1VgFd5cPbkm2MbpuSQ=";
+  };
+
+  cargoHash = "sha256-25lZM3vPH45WV4qQU+WtzWn7AtLpnU66serlePqzi48=";
+
+  # The relay test starts a session bus without a system-wide D-Bus configuration.
+  postPatch = ''
+    substituteInPlace src/session/host_services.rs \
+      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+    libxcb
+    libxkbcommon
+  ];
+
+  # Avoid fat LTO across the entire GPUI dependency graph.
+  env = {
+    CARGO_PROFILE_RELEASE_LTO = "off";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+  };
+
+  nativeCheckInputs = x11Tools;
+
+  postFixup = ''
+    # GPUI loads the display and graphics libraries dynamically.
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+      ]
+    } "$out/bin/agent-workspace-linux"
+    wrapProgram "$out/bin/agent-workspace-linux" \
+      --set-default AGENT_WORKSPACE_ATSPI_REGISTRY ${at-spi2-core}/share/dbus-1/accessibility-services/org.a11y.atspi.Registry.service \
+      --suffix PATH : ${lib.makeBinPath (x11Tools ++ kwinTools)}
+  '';
+
+  meta = {
+    description = "Isolated Linux desktop workspaces for AI agents";
+    homepage = "https://github.com/agent-sh/agent-workspace-linux";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.repparw ];
+    mainProgram = "agent-workspace-linux";
+    platforms = lib.platforms.linux;
+  };
+})
