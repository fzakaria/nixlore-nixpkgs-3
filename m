From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] neuwld: init at 0-unstable-2026-08-13
Date: Mon, 21 Dec 2026 11:37:04 +0000
Message-ID: <605459.patch.1ddf1dfe698a@nixpkgs.nixlore.dev>
In-Reply-To: <605459@nixpkgs.nixlore.dev>
References: <605459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605459/commits/1ddf1dfe698a550a6ccb6dd672a96a39fd8ecb41
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/neuwld/package.nix | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuwld/package.nix

diff --git a/pkgs/by-name/ne/neuwld/package.nix b/pkgs/by-name/ne/neuwld/package.nix
new file mode 100644
index 000000000000..de55c07d136d
--- /dev/null
+++ b/pkgs/by-name/ne/neuwld/package.nix
@@ -0,0 +1,70 @@
+{
+  fetchFromSourcehut,
+  fontconfig,
+  lib,
+  freetype,
+  libdrm,
+  meson,
+  ninja,
+  nix-update-script,
+  pixman,
+  pkg-config,
+  stdenv,
+  wayland,
+  wayland-scanner,
+  drmSupport ? lib.meta.availableOn stdenv.hostPlatform libdrm,
+  waylandSupport ? lib.meta.availableOn stdenv.hostPlatform wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neuwld";
+  version = "0-unstable-2026-08-13";
+
+  src = fetchFromSourcehut {
+    owner = "~shrub900";
+    repo = "neuwld";
+    rev = "554f827cadfdfcc276c709dbffa3b2b04c70cf7c";
+    hash = "sha256-KAK4/TpNekaonN0yxi4/5mRdZL1uxYdGmwl41FRH5wU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ lib.optional (waylandSupport && drmSupport) wayland-scanner;
+
+  # Static library, so wld.pc lists every dependency under Requires
+  propagatedBuildInputs = [
+    fontconfig
+    pixman
+    freetype
+  ]
+  ++ lib.optional drmSupport libdrm
+  ++ lib.optional waylandSupport wayland;
+
+  mesonFlags = [
+    (lib.mesonEnable "wayland" waylandSupport)
+    (lib.mesonEnable "drm" drmSupport)
+    # Doxygen only provides a run target, so nothing is built or installed
+    (lib.mesonEnable "doxygen" false)
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Drawing library that targets Wayland";
+    homepage = "https://git.sr.ht/~shrub900/neuwld";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ricardomaps
+      yiyu
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
