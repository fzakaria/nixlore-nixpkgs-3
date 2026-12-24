From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] avcpp: init at 3.2.1
Date: Thu, 24 Dec 2026 09:17:03 +0000
Message-ID: <606826.patch.005fadf11004@nixpkgs.nixlore.dev>
In-Reply-To: <606826@nixpkgs.nixlore.dev>
References: <606826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606826/commits/005fadf11004f18a9766b0b42f111971b63ecc99
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/av/avcpp/package.nix | 70 +++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/av/avcpp/package.nix

diff --git a/pkgs/by-name/av/avcpp/package.nix b/pkgs/by-name/av/avcpp/package.nix
new file mode 100644
index 000000000000..36c462afa662
--- /dev/null
+++ b/pkgs/by-name/av/avcpp/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ffmpeg,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "avcpp";
+  version = "3.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "h4tr3d";
+    repo = "avcpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cv0PaUfMV9NQyY6i8lngy5TMVxJrgEqV7UIhOeRUBbc=";
+  };
+
+  postPatch = ''
+    # CMAKE_INSTALL_LIBDIR is absolute in nixpkgs, so the prefix would be added twice
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail '"''${CMAKE_INSTALL_PREFIX}/''${CMAKE_INSTALL_LIBDIR}/cmake/avcpp"' '"''${CMAKE_INSTALL_LIBDIR}/cmake/avcpp"'
+
+    # The template uses variables that the build never sets
+    substituteInPlace src/avcpp/libavcpp.pc.in \
+      --replace-fail 'libdir=''${prefix}/@LIB_INSTALL_DIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail 'includedir=''${prefix}/@INC_INSTALL_DIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  # The headers include FFmpeg's, and libavcpp.pc requires its libraries
+  propagatedBuildInputs = [ ffmpeg ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "AV_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "AV_ENABLE_SHARED" true)
+    (lib.cmakeBool "AV_ENABLE_STATIC" false)
+    # The tests download Catch2 and sample media at build time
+    (lib.cmakeBool "AVCPP_ENABLE_TESTS" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ wrapper for FFmpeg";
+    homepage = "https://github.com/h4tr3d/avcpp";
+    changelog = "https://github.com/h4tr3d/avcpp/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      lgpl21Only
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.unix;
+  };
+})
