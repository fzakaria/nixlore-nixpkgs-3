From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scroll: init at 1.12.22
Date: Wed, 22 Jul 2026 19:27:50 +0000
Message-ID: <544657.patch.737959d79ea8@nixpkgs.nixlore.dev>
In-Reply-To: <544657@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657/commits/737959d79ea80b8165502f140a6f169001d685fa
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-unwrapped/package.nix | 100 +++++++++++++++++++
 pkgs/by-name/sc/scroll/package.nix           |  30 ++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sc/scroll/package.nix

diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
new file mode 100644
index 000000000000..8783d7745f2d
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/package.nix
@@ -0,0 +1,100 @@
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
+    __structuredAttrs = true;
+    strictDeps = true;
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
+      tag = finalAttrs.version;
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
+      (lib.mesonOption "c_args" "-Wno-error=maybe-uninitialized")
+      (lib.mesonEnable "wlroots:xwayland" finalAttrs.enableXWayland)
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
+      changelog = "https://github.com/dawsers/scroll/releases/tag/${finalAttrs.version}";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+      maintainers = with lib.maintainers; [ olimoli ];
+      mainProgram = "scroll";
+    };
+  }
+)
diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
new file mode 100644
index 000000000000..46a76be6871a
--- /dev/null
+++ b/pkgs/by-name/sc/scroll/package.nix
@@ -0,0 +1,30 @@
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
+(sway.override {
+  sway-unwrapped = scroll-unwrapped;
+
+  inherit
+    withBaseWrapper
+    extraSessionCommands
+    withGtkWrapper
+    extraOptions
+    isNixOS
+    enableXWayland
+    dbusSupport
+    ;
+}).overrideAttrs
+  {
+    __structuredAttrs = true;
+    strictDeps = true;
+  }
