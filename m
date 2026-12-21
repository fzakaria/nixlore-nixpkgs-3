From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neuswc: init at 0-unstable-2026-10-02
Date: Mon, 21 Dec 2026 11:37:05 +0000
Message-ID: <605459.patch.97a2217ccec1@nixpkgs.nixlore.dev>
In-Reply-To: <605459@nixpkgs.nixlore.dev>
References: <605459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605459/commits/97a2217ccec10ae361d7a4728e792e5d4d60ba4f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ricmaps <ricardomapurungajunior@gmail.com>
Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/neuswc/package.nix | 108 +++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuswc/package.nix

diff --git a/pkgs/by-name/ne/neuswc/package.nix b/pkgs/by-name/ne/neuswc/package.nix
new file mode 100644
index 000000000000..040a5d171cd2
--- /dev/null
+++ b/pkgs/by-name/ne/neuswc/package.nix
@@ -0,0 +1,108 @@
+{
+  buildPackages,
+  fetchFromSourcehut,
+  lib,
+  libdrm,
+  libinput,
+  libxcb,
+  libxcb-wm,
+  libxkbcommon,
+  meson,
+  neuwld,
+  ninja,
+  nix-update-script,
+  pixman,
+  pkg-config,
+  stdenv,
+  udev,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xwayland,
+  xwaylandSupport ? videoBackend == "drm",
+  videoBackend ? "drm",
+}:
+
+assert lib.assertOneOf "videoBackend" videoBackend [
+  "drm"
+  "fb"
+];
+assert lib.assertMsg (
+  xwaylandSupport -> videoBackend == "drm"
+) "Enable the DRM video backend to use XWayland.";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neuswc";
+  version = "0-unstable-2026-10-02";
+
+  src = fetchFromSourcehut {
+    owner = "~shrub900";
+    repo = "neuswc";
+    rev = "d1ec3e24c7e0b7400dc5c0e4dfb7194e805a489d";
+    hash = "sha256-6QOMs94SrW/RnYd8oZFgx5IBipDCH61cnEUdVNgknPo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libinput
+    libxkbcommon
+    (neuwld.override { drmSupport = videoBackend == "drm"; })
+    pixman
+    udev
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals xwaylandSupport [
+    xwayland
+    libxcb
+    libxcb-wm
+  ]
+  ++ lib.optional (videoBackend == "drm") libdrm;
+
+  # Required by swc.pc
+  propagatedBuildInputs = [ wayland ];
+
+  postPatch = ''
+    # Cursor data generator runs on the build machine, where the host-only
+    # project arguments such as -D_GNU_SOURCE do not apply
+    substituteInPlace cursor/meson.build \
+      --replace-fail "executable('convert_cont', 'convert_font.c')" \
+                     "executable('convert_cont', 'convert_font.c', c_args: '-D_GNU_SOURCE', native: true)"
+  ''
+  # Xwayland is spawned through PATH, which may not contain it at runtime
+  + lib.optionalString xwaylandSupport ''
+    substituteInPlace libswc/xserver.c \
+      --replace-fail 'execlp("Xwayland",' 'execlp("${lib.getExe xwayland}",'
+  '';
+
+  mesonFlags = [
+    (lib.mesonEnable "xwayland" xwaylandSupport)
+    (lib.mesonOption "video" videoBackend)
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Fork of the swc Wayland compositor library used by hevel";
+    homepage = "https://git.sr.ht/~shrub900/neuswc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ricardomaps
+      yiyu
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
