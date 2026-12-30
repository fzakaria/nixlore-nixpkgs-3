From: "Tim" <l@lalala.ing>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] open-bamboo-networking: init at 2.4.1
Date: Wed, 30 Dec 2026 15:27:43 +0000
Message-ID: <609474.patch.5a0a46c37a32@nixpkgs.nixlore.dev>
In-Reply-To: <609474@nixpkgs.nixlore.dev>
References: <609474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609474/commits/5a0a46c37a32e1a5ccaf064e5eba81ab334ec4ed
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Google Gemini)
---
 .../op/open-bamboo-networking/package.nix     | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/op/open-bamboo-networking/package.nix

diff --git a/pkgs/by-name/op/open-bamboo-networking/package.nix b/pkgs/by-name/op/open-bamboo-networking/package.nix
new file mode 100644
index 000000000000..db9a9b076baa
--- /dev/null
+++ b/pkgs/by-name/op/open-bamboo-networking/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  curl,
+  openssl,
+  uthash,
+  zlib,
+  mosquitto,
+  cjson,
+  nix-update-script,
+  clientType ? "bambu_studio",
+  obnVersion ? (if clientType == "orca_slicer" then "02.08.04.99" else "02.08.00.99"),
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-bamboo-networking";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ClusterM";
+    repo = "open-bamboo-networking";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f7xwbuqFEzZsYstTqdQaUMvZniMeBuTrW6vU8Ibns2k=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    openssl
+    uthash
+    zlib
+  ];
+
+  # VendorMosquitto.cmake patches mosquitto sources in-place during configure
+  # and builds static PIC libraries for embedding into libbambu_networking.so.
+  preConfigure = ''
+    cp -r ${mosquitto.src} _mosquitto
+    chmod -R u+w _mosquitto
+    # Mosquitto >= 2.1.4 passes CONFIG to find_package(cJSON), bypassing OBN's FindcJSON.cmake.
+    substituteInPlace _mosquitto/CMakeLists.txt \
+      --replace-quiet "find_package(cJSON CONFIG REQUIRED)" "find_package(cJSON REQUIRED)"
+    cmakeFlags+=("-DFETCHCONTENT_SOURCE_DIR_ECLIPSE_MOSQUITTO=$PWD/_mosquitto")
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "OBN_CLIENT_TYPE" clientType)
+    (lib.cmakeFeature "OBN_VERSION" obnVersion)
+    (lib.cmakeBool "OBN_RELEASE" true)
+    (lib.cmakeBool "OBN_PATCH_CLIENT_CONF" false)
+    (lib.cmakeBool "OBN_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CJSON" "${cjson.src}")
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source drop-in replacement for Bambu Studio / OrcaSlicer's bambu_networking plugin";
+    homepage = "https://github.com/ClusterM/open-bamboo-networking";
+    changelog = "https://github.com/ClusterM/open-bamboo-networking/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ l4l4l4l4 ];
+    platforms = lib.platforms.linux;
+  };
+})
