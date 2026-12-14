From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] minkipc: init at 1.3.0
Date: Mon, 14 Dec 2026 19:56:41 +0000
Message-ID: <602453.patch.54a12049949a@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453/commits/54a12049949acdc91609a637f4229376509027e0
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214195641.HbIQMjpLz-CoGFSWtjwz5EWrmanLHvfUTjot1cI8Q_A@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/mi/minkipc/package.nix | 84 +++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/mi/minkipc/package.nix

diff --git a/pkgs/by-name/mi/minkipc/package.nix b/pkgs/by-name/mi/minkipc/package.nix
new file mode 100644
index 000000000000..c36fa6bfb47a
--- /dev/null
+++ b/pkgs/by-name/mi/minkipc/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  glib,
+  linuxHeaders,
+  mink-idl-compiler,
+  openssl,
+  python3,
+  qcbor,
+  qcomtee,
+  nix-update-script,
+  taDir ? "/run/current-system/sw/lib/qtee-tas",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minkipc";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "minkipc";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-K7Zo0go+s9T/eGUEuEjXkJH22xXc5C5XtIerKoAeIpU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    mink-idl-compiler
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    glib
+    linuxHeaders
+    openssl
+    qcbor
+    qcomtee
+  ];
+
+  postPatch = ''
+    patchShebangs qtee_supplicant/sfs_config.in
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeBool "BUILD_UNITTEST" true)
+    (lib.cmakeBool "USE_GLIB" true)
+    (lib.cmakeFeature "MINKIDLC_BIN_DIR" "${mink-idl-compiler}/bin")
+    (lib.cmakeFeature "QCBOR_DIR_HINT" "${qcbor}")
+    (lib.cmakeFeature "QCOMTEE_DIR_HINT" "${qcomtee}")
+    (lib.cmakeFeature "SYSTEMD_UNIT_DIR" "${placeholder "out"}/lib/systemd/system")
+    (lib.cmakeFeature "UDEV_DIR" "${placeholder "out"}/lib/udev/rules.d")
+    (lib.cmakeFeature "TA_DIR" taDir)
+    (lib.cmakeFeature "DISTRO_GROUP" "qcomtee")
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qualcomm Mink IPC libraries, QTEE supplicant, and listeners";
+    homepage = "https://github.com/qualcomm/minkipc";
+    changelog = "https://github.com/qualcomm/minkipc/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = [
+      "aarch64-linux"
+      "armv7l-linux"
+    ];
+    mainProgram = "qtee_supplicant";
+  };
+})
