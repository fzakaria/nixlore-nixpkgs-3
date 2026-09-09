From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdrmtap: init at 0.6.1
Date: Wed, 09 Sep 2026 20:40:56 +0000
Message-ID: <561724.patch.3627a735e145@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724/commits/3627a735e1459125525f6c8d348aed8e96efa29a
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdrmtap/package.nix | 81 +++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/li/libdrmtap/package.nix

diff --git a/pkgs/by-name/li/libdrmtap/package.nix b/pkgs/by-name/li/libdrmtap/package.nix
new file mode 100644
index 000000000000..7619cf343665
--- /dev/null
+++ b/pkgs/by-name/li/libdrmtap/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libdrm,
+  libglvnd,
+  libva,
+}:
+
+stdenv.mkDerivation {
+  pname = "libdrmtap";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "rustdesk-org";
+    repo = "libdrmtap";
+    # Keep in sync with LIBDRMTAP_SHA_PINNED in RustDesk's build.py
+    rev = "12600215d37ae66417a8dcef1e56c01ccf2933ac";
+    hash = "sha256-GIUlV15ihiZ1sler4YZCCWpWRixRPVyPzCYBFILVX5o=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "static"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libdrm
+    libglvnd
+    libva
+  ];
+
+  postPatch = ''
+    patchShebangs --build tools/check-abi-symbols.sh
+
+    # Keep GPU libraries loaded lazily, with paths that work on NixOS.
+    substituteInPlace src/gpu_egl.c \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libglvnd}/lib/libEGL.so.1"' \
+      --replace-fail '"libEGL.so"' '"${lib.getLib libglvnd}/lib/libEGL.so"' \
+      --replace-fail '"libGLESv2.so.2"' '"${lib.getLib libglvnd}/lib/libGLESv2.so.2"' \
+      --replace-fail '"libGLESv2.so"' '"${lib.getLib libglvnd}/lib/libGLESv2.so"'
+  '';
+
+  mesonFlags = [
+    # RustDesk loads the library in its own service and does not use the helper.
+    (lib.mesonEnable "helper" false)
+    (lib.mesonEnable "egl" true)
+  ];
+
+  doCheck = true;
+  # Integration tests require a DRM device.
+  mesonCheckFlags = [
+    "--suite"
+    "unit"
+  ];
+
+  postInstall = ''
+    moveToOutput lib/libdrmtap.a "$static"
+  '';
+
+  meta = {
+    description = "DRM/KMS screen capture library for Linux";
+    homepage = "https://github.com/rustdesk-org/libdrmtap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ telometto ];
+    platforms = lib.platforms.linux;
+  };
+}
