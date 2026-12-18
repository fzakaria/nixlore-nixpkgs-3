From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] dux-qt-runtime: init at 0.4.86
Date: Fri, 18 Dec 2026 12:36:57 +0000
Message-ID: <604193.patch.5ee545bbb281@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/5ee545bbb28135df970c72dc1e8da30e81565b38
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-qt-runtime/package.nix | 112 +++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/du/dux-qt-runtime/package.nix

diff --git a/pkgs/by-name/du/dux-qt-runtime/package.nix b/pkgs/by-name/du/dux-qt-runtime/package.nix
new file mode 100644
index 000000000000..ddd97caa470c
--- /dev/null
+++ b/pkgs/by-name/du/dux-qt-runtime/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+
+  pkg-config,
+  cmake,
+  ninja,
+  spirv-tools,
+  vulkan-headers,
+  qt6,
+  cpptrace,
+  cli11,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libxcb,
+  libdrm,
+  libgbm,
+  pipewire,
+  pam,
+  glib,
+  polkit,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dux-qt-runtime";
+  version = "0.4.86";
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-qt-runtime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w2xhmaGgSvensKfn1RTLUoeaVEB30nbIJywbBdGs9JI=";
+  };
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.qtshadertools
+    spirv-tools
+    vulkan-headers
+    wayland-scanner
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtwayland
+    qt6.qtsvg
+    cli11
+    wayland
+    wayland-protocols
+    libdrm
+    libgbm
+    cpptrace
+    libxcb
+    pam
+    pipewire
+    glib
+    polkit
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "DISTRIBUTOR" "Nixpkgs")
+    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
+  ];
+
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+  dontStrip = false;
+
+  # dux-go looks for the runtime next to the executable before trying dlopen
+  # by soname. Keep both in libexec so the library stays out of PATH.
+  passthru.wrapDuxApp =
+    {
+      program,
+      extraQtPackages ? [ ],
+      extraArgs ? "",
+    }:
+    let
+      qtPackages = [
+        qt6.qtbase
+        qt6.qtdeclarative
+        qt6.qtsvg
+        qt6.qtwayland
+      ]
+      ++ extraQtPackages;
+    in
+    ''
+      mkdir -p $out/libexec
+      mv $out/bin/${program} $out/libexec/
+      ln -s ${finalAttrs.finalPackage}/lib/libdux-qt-runtime.so.0 $out/libexec/
+      makeWrapper $out/libexec/${program} $out/bin/${program} \
+        ${lib.trim extraArgs} \
+        --prefix NIXPKGS_QT6_QML_IMPORT_PATH : "${lib.makeSearchPath qt6.qtbase.qtQmlPrefix qtPackages}" \
+        --prefix QT_PLUGIN_PATH : "${lib.makeSearchPath qt6.qtbase.qtPluginPrefix qtPackages}"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/duxlabs-dev/dux-qt-runtime";
+    description = "Shared Qt Quick runtime for Dux desktop applications";
+    license = lib.licenses.lgpl3Only;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.duxlabs ];
+  };
+})
