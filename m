From: "0rgl" <30941756+0rgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nordend: init at 0.17.0
Date: Thu, 03 Dec 2026 13:32:40 +0000
Message-ID: <597060.patch.7fbbcdd7e296@nixpkgs.nixlore.dev>
In-Reply-To: <597060@nixpkgs.nixlore.dev>
References: <597060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060/commits/7fbbcdd7e2963ff3fea2d268004a9bd62909b9bc
X-GitHub-Login: 0rgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/no/nordend/package.nix | 98 +++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/no/nordend/package.nix

diff --git a/pkgs/by-name/no/nordend/package.nix b/pkgs/by-name/no/nordend/package.nix
new file mode 100644
index 000000000000..39188d7431df
--- /dev/null
+++ b/pkgs/by-name/no/nordend/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gettext,
+  ninja,
+  pkg-config,
+  makeWrapper,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libGL,
+  libxkbcommon,
+  harfbuzz,
+  freetype,
+  fontconfig,
+  tomlplusplus,
+  libwebp,
+  libjxl,
+  lcms2,
+  pcre2,
+  zlib,
+  doctest,
+  shared-mime-info,
+  hicolor-icon-theme,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nordend";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "0rgl";
+    repo = "nordend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Pb2JjBwXtogy3JG5pGmPEgxx0gqDIwRbSkk/Y7QLACU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    ninja
+    pkg-config
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayland-scanner
+    libGL
+    libxkbcommon
+    harfbuzz
+    freetype
+    fontconfig
+    tomlplusplus
+    libwebp
+    libjxl
+    lcms2
+    pcre2
+    zlib
+  ];
+
+  checkInputs = [
+    doctest
+    shared-mime-info
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "NORDEND_WERROR" false)
+    (lib.cmakeBool "NORDEND_BUILD_TESTS" true)
+  ];
+
+  doCheck = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/nordend \
+      --suffix XDG_DATA_DIRS : ${shared-mime-info}/share:${hicolor-icon-theme}/share
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, native file manager for Wayland, made for photographers";
+    homepage = "https://github.com/0rgl/nordend";
+    changelog = "https://github.com/0rgl/nordend/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "nordend";
+    maintainers = [ lib.maintainers._0rgl ];
+  };
+})
