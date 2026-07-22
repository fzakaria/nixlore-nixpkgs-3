From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scroll: init at 1.12.22
Date: Wed, 22 Jul 2026 19:27:50 +0000
Message-ID: <544657.patch.e09f931810eb@nixpkgs.nixlore.dev>
In-Reply-To: <544657@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657/commits/e09f931810ebdb0ecbfdccf3340a2a8e5d9b77f6
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/scroll-unwrapped/fix-paths.patch       |  12 ++
 .../load-configuration-from-etc.patch         |  29 +++
 pkgs/by-name/sc/scroll-unwrapped/package.nix  | 178 ++++++++++++++++++
 .../scroll-config-nixos-paths.patch           |  24 +++
 ...croll-config-no-nix-store-references.patch |  22 +++
 pkgs/by-name/sc/scroll/package.nix            |  30 +++
 6 files changed, 295 insertions(+)
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/fix-paths.patch
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/load-configuration-from-etc.patch
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/scroll-config-nixos-paths.patch
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/scroll-config-no-nix-store-references.patch
 create mode 100644 pkgs/by-name/sc/scroll/package.nix

diff --git a/pkgs/by-name/sc/scroll-unwrapped/fix-paths.patch b/pkgs/by-name/sc/scroll-unwrapped/fix-paths.patch
new file mode 100644
index 000000000000..a86a3bad1421
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/fix-paths.patch
@@ -0,0 +1,12 @@
+--- a/sway/config.c
++++ b/sway/config.c
+@@ -403,7 +403,7 @@ static void config_defaults(struct sway_config *config) {
+ 
+ 	if (!(config->active_bar_modifiers = create_list())) goto cleanup;
+ 
+-	if (!(config->swaybg_command = strdup("swaybg"))) goto cleanup;
++	if (!(config->swaybg_command = strdup("@swaybg@/bin/swaybg"))) goto cleanup;
+ 
+ 	if (!(config->config_chain = create_list())) goto cleanup;
+ 	config->current_config_path = NULL;
+
diff --git a/pkgs/by-name/sc/scroll-unwrapped/load-configuration-from-etc.patch b/pkgs/by-name/sc/scroll-unwrapped/load-configuration-from-etc.patch
new file mode 100644
index 000000000000..05b3e057eb39
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/load-configuration-from-etc.patch
@@ -0,0 +1,29 @@
+diff --git a/meson.build b/meson.build
+index 32110b0c..a12b6211 100644
+--- a/meson.build
++++ b/meson.build
+@@ -155,7 +155,8 @@ if scdoc.found()
+ 	endforeach
+ endif
+ 
+-add_project_arguments('-DSYSCONFDIR="/@0@"'.format(join_paths(prefix, sysconfdir)), language : 'c')
++add_project_arguments('-DSYSCONFDIR="/@0@"'.format(sysconfdir), language : 'c')
++add_project_arguments('-DNIX_SYSCONFDIR="/@0@"'.format(join_paths(prefix, sysconfdir)), language : 'c')
+ 
+ version = '"@0@"'.format(meson.project_version())
+ git = find_program('git', native: true, required: false)
+diff --git a/sway/config.c b/sway/config.c
+index 7e91e58c..34f24b44 100644
+--- a/sway/config.c
++++ b/sway/config.c
+@@ -565,7 +565,8 @@ static char *get_config_path(void) {
+ 		{ .prefix = home, .config_folder = ".i3"},
+ 		{ .prefix = config_home, .config_folder = "i3"},
+ 		{ .prefix = SYSCONFDIR, .config_folder = "scroll"},
+-		{ .prefix = SYSCONFDIR, .config_folder = "i3"}
++		{ .prefix = SYSCONFDIR, .config_folder = "i3"},
++		{ .prefix = NIX_SYSCONFDIR, .config_folder = "scroll"}
+ 	};
+ 
+ 	size_t num_config_paths = sizeof(config_paths)/sizeof(config_paths[0]);
+
diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
new file mode 100644
index 000000000000..2ed38e67a490
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/package.nix
@@ -0,0 +1,178 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  # Sway deps:
+  swaybg,
+  pkg-config,
+  meson,
+  ninja,
+  wayland-scanner,
+  scdoc,
+  libGL,
+  wayland,
+  libxkbcommon,
+  pcre2,
+  json_c,
+  libevdev,
+  pango,
+  cairo,
+  libinput,
+  gdk-pixbuf,
+  librsvg,
+  wayland-protocols,
+  libdrm,
+  evdev-proto,
+  libxcb-wm,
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scroll-unwrapped";
+  version = "1.12.22";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  inherit
+    enableXWayland
+    isNixOS
+    systemdSupport
+    trayEnabled
+    ;
+  src = fetchFromGitHub {
+    owner = "dawsers";
+    repo = "scroll";
+    tag = finalAttrs.version;
+    hash = "sha256-nG49it/WSl0q1j8EjB9g16xFbGuJziTtx8/G61GdPik=";
+  };
+
+  patches = [
+    (replaceVars ./fix-paths.patch {
+      inherit swaybg;
+    })
+
+    ./load-configuration-from-etc.patch
+
+    # scroll already includes the LIBINPUT_CONFIG_SCROLL_CIRCULAR patch
+  ]
+  ++ lib.optionals (!finalAttrs.isNixOS) [
+    # References to /nix/store/... will get GC'ed which causes problems when
+    # copying the default configuration:
+    ./scroll-config-no-nix-store-references.patch
+  ]
+  ++ lib.optionals finalAttrs.isNixOS [
+    # Use /run/current-system/sw/share and /etc instead of /nix/store
+    # references:
+    ./scroll-config-nixos-paths.patch
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    scdoc
+    glslang
+    lcms
+    hwdata
+    libliftoff
+  ];
+
+  buildInputs = [
+    libGL
+    wayland
+    libxkbcommon
+    pcre2
+    json_c
+    libevdev
+    pango
+    cairo
+    libinput
+    gdk-pixbuf
+    librsvg
+    wayland-protocols
+    libdrm
+    lua54Packages.lua
+    vulkan-loader
+    xwayland
+    seatd
+    lcms
+    libdisplay-info
+    libxcb-render-util
+    libxcb-errors
+    libliftoff
+    libgbm
+    readline
+    # not adding wlroots_0_20; scroll bundles its own wlroots fork
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    evdev-proto
+  ]
+  ++ lib.optionals finalAttrs.enableXWayland [
+    libxcb-wm
+  ];
+
+  mesonFlags =
+    let
+      inherit (lib.strings) mesonBool mesonEnable mesonOption;
+
+      # The "sd-bus-provider" meson option does not include a "none" option,
+      # but it is silently ignored iff "-Dtray=disabled".  We use "basu"
+      # (which is not in nixpkgs) instead of "none" to alert us if this
+      # changes: https://github.com/swaywm/sway/issues/6843#issuecomment-1047288761
+      # assert trayEnabled -> systemdSupport && dbusSupport;
+
+      sd-bus-provider = if systemdSupport then "libsystemd" else "basu";
+    in
+    [
+      (mesonOption "sd-bus-provider" sd-bus-provider)
+      (mesonEnable "tray" finalAttrs.trayEnabled)
+      (mesonBool "werror" false)
+      (mesonOption "c_args" "-Wno-error=maybe-uninitialized")
+      (mesonEnable "wlroots:xwayland" finalAttrs.enableXWayland)
+    ];
+
+  passthru.tests = { };
+
+  meta = {
+    description = "Sway fork with a scrolling tiling layout";
+    longDescription = ''
+      Scroll is a Wayland compositor forked from Sway. The main difference is
+      scroll only supports a scrolling layout similar to PaperWM.
+      scroll works very similarly to hyprscroller and is mostly compatible with
+      Sway configurations aside from the window layout. It adds some features
+      such as animations, overview and jump modes, Lua scripting, trails and
+      trailmarks or pinning windows.
+    '';
+    homepage = "https://github.com/dawsers/scroll";
+    changelog = "https://github.com/dawsers/scroll/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    maintainers = with lib.maintainers; [ olimoli ];
+    mainProgram = "scroll";
+  };
+})
diff --git a/pkgs/by-name/sc/scroll-unwrapped/scroll-config-nixos-paths.patch b/pkgs/by-name/sc/scroll-unwrapped/scroll-config-nixos-paths.patch
new file mode 100644
index 000000000000..3cdf425492b2
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/scroll-config-nixos-paths.patch
@@ -0,0 +1,24 @@
+diff --git a/config.in b/config.in
+index a2d97dbf..9716466f 100644
+--- a/config.in
++++ b/config.in
+@@ -22,8 +22,8 @@ set $menu wmenu-run
+ 
+ ### Output configuration
+ #
+-# Default wallpaper (more resolutions are available in @datadir@/backgrounds/scroll/)
+-# output * bg @datadir@/backgrounds/scroll/Sway_Wallpaper_Blue_1920x1080.png fill
++# Default wallpaper (more resolutions are available in /run/current-system/sw/share/backgrounds/scroll/)
++# output * bg /run/current-system/sw/share/backgrounds/scroll/Sway_Wallpaper_Blue_1920x1080.png fill
+ #
+ # Example configuration:
+ #
+@@ -809,5 +809,5 @@ bar {
+         scroller #2F343AFF #055E20FF #FFFFFFFF
+     }
+ }
+-#
+-# include @sysconfdir@/scroll/config.d/*
++
++include /etc/scroll/config.d/*
+
diff --git a/pkgs/by-name/sc/scroll-unwrapped/scroll-config-no-nix-store-references.patch b/pkgs/by-name/sc/scroll-unwrapped/scroll-config-no-nix-store-references.patch
new file mode 100644
index 000000000000..506bca74c904
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/scroll-config-no-nix-store-references.patch
@@ -0,0 +1,22 @@
+diff --git a/config.in b/config.in
+index a2d97dbf..7186869d 100644
+--- a/config.in
++++ b/config.in
+@@ -22,8 +22,8 @@ set $menu wmenu-run
+ 
+ ### Output configuration
+ #
+-# Default wallpaper (more resolutions are available in @datadir@/backgrounds/scroll/)
+-# output * bg @datadir@/backgrounds/scroll/Sway_Wallpaper_Blue_1920x1080.png fill
++# Default wallpaper
++# output * bg ~/.config/sway/backgrounds/scroll/Sway_Wallpaper_Blue_1920x1080.png fill
+ #
+ # Example configuration:
+ #
+@@ -809,5 +809,3 @@ bar {
+         scroller #2F343AFF #055E20FF #FFFFFFFF
+     }
+ }
+-#
+-# include @sysconfdir@/scroll/config.d/*
+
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
