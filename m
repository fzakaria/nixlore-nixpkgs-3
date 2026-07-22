From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scroll: init at 1.12.22
Date: Wed, 22 Jul 2026 19:27:50 +0000
Message-ID: <544657.patch.6df6669a4ba9@nixpkgs.nixlore.dev>
In-Reply-To: <544657@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657/commits/6df6669a4ba930d159a25092b0c5c00f5617668b
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-unwrapped/package.nix | 96 ++++++++++++++++++++
 pkgs/by-name/sc/scroll/package.nix           | 25 +++++
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sc/scroll/package.nix

diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
new file mode 100644
index 000000000000..59db7472c503
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/package.nix
@@ -0,0 +1,96 @@
+{
+  sway-unwrapped,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wlroots_0_20,
+  # Scroll-specific:
+  glslang,
+  hwdata,
+  lua54Packages,
+  vulkan-loader,
+  xwayland,
+  seatd,
+  lcms,
+  libdisplay-info,
+  libxcb-render-util,
+  libxcb-errors,
+  libliftoff,
+  libgbm,
+  readline,
+  # Used by the NixOS module:
+  isNixOS ? false,
+  enableXWayland ? true,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  trayEnabled ? systemdSupport,
+}:
+sway-unwrapped.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "scroll-unwrapped";
+    version = "1.12.22";
+
+    inherit
+      enableXWayland
+      isNixOS
+      systemdSupport
+      trayEnabled
+      ;
+    src = fetchFromGitHub {
+      owner = "dawsers";
+      repo = "scroll";
+      rev = finalAttrs.version;
+      hash = "sha256-nG49it/WSl0q1j8EjB9g16xFbGuJziTtx8/G61GdPik=";
+    };
+
+    patches = [ ];
+
+    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [
+      glslang
+      lcms
+      hwdata
+      libliftoff
+    ];
+
+    buildInputs =
+      # scroll bundles its own wlroots fork
+      (lib.remove (wlroots_0_20.override { inherit (finalAttrs) enableXWayland; }) prevAttrs.buildInputs)
+      ++ [
+        lua54Packages.lua
+        vulkan-loader
+        xwayland
+        seatd
+        lcms
+        libdisplay-info
+        libxcb-render-util
+        libxcb-errors
+        libliftoff
+        libgbm
+        readline
+      ];
+
+    mesonFlags = prevAttrs.mesonFlags ++ [
+      "-Dc_args=-Wno-error=maybe-uninitialized"
+    ];
+
+    passthru.tests = { };
+
+    meta = {
+      description = "Sway fork with a scrolling tiling layout";
+      longDescription = ''
+        Scroll is a Wayland compositor forked from Sway. The main difference is
+        scroll only supports a scrolling layout similar to PaperWM.
+        scroll works very similarly to hyprscroller and is mostly compatible with
+        Sway configurations aside from the window layout. It adds some features
+        such as animations, overview and jump modes, Lua scripting, trails and
+        trailmarks or pinning windows.
+      '';
+      homepage = "https://github.com/dawsers/scroll";
+      changelog = "https://github.com/dawsers/scroll/tag/${finalAttrs.version}";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+      maintainers = with lib.maintainers; [ olimoli ];
+      mainProgram = "scroll";
+    };
+  }
+)
diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
new file mode 100644
index 000000000000..a06e1c98227b
--- /dev/null
+++ b/pkgs/by-name/sc/scroll/package.nix
@@ -0,0 +1,25 @@
+{
+  sway,
+  scroll-unwrapped,
+  withBaseWrapper ? true,
+  extraSessionCommands ? "",
+  withGtkWrapper ? false,
+  extraOptions ? [ ], # E.g.: [ "--verbose" ]
+  # Used by the NixOS module:
+  isNixOS ? false,
+
+  enableXWayland ? true,
+  dbusSupport ? true,
+}:
+sway.override {
+  sway-unwrapped = scroll-unwrapped;
+  inherit
+    withBaseWrapper
+    extraSessionCommands
+    withGtkWrapper
+    extraOptions
+    isNixOS
+    enableXWayland
+    dbusSupport
+    ;
+}
