From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-ptz: init at 0.19.2
Date: Fri, 18 Dec 2026 11:05:07 +0000
Message-ID: <604156.patch.d93ac50abfd6@nixpkgs.nixlore.dev>
In-Reply-To: <604156@nixpkgs.nixlore.dev>
References: <604156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604156/commits/d93ac50abfd6bda5bba8550457af8a3fd26218ca
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-ptz/package.nix               | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
new file mode 100644
index 000000000000..60d68792ff83
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  SDL2,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-ptz";
+  version = "0.19.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "glikely";
+    repo = "obs-ptz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8aV/kPYDSFX8SHJA0opQiGTBC7n/bGavzk9GB0lHWno=";
+  };
+
+  # The version is taken from `git describe`, which is unavailable in the sandbox
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMMAND git describe --tags --dirty' 'COMMAND echo ${finalAttrs.version}'
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+    qt6.qtserialport
+    qt6.qtsvg
+    SDL2
+  ];
+
+  # SDL's immintrin.h include clashes with the SIMDe aliases pulled in by libobs
+  env.NIX_CFLAGS_COMPILE = "-DSDL_DISABLE_IMMINTRIN_H";
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_SERIALPORT" true)
+    (lib.cmakeBool "ENABLE_JOYSTICK" true)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to control pan, tilt and zoom cameras";
+    homepage = "https://github.com/glikely/obs-ptz";
+    changelog = "https://github.com/glikely/obs-ptz/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
