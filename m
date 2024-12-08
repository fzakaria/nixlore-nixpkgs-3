From: "JohnMolotov" <john.molotov@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qsp: init
Date: Sun, 08 Dec 2024 09:06:05 +0000
Message-ID: <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
In-Reply-To: <363124@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124/commits/ecf6d4452ba4c8699fbaae66c2a874af04248d9b
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/qs/qsp/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/qs/qsp/package.nix

diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
new file mode 100644
index 000000000000..d2cf21c4f935
--- /dev/null
+++ b/pkgs/by-name/qs/qsp/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  oniguruma,
+}:
+stdenv.mkDerivation {
+  pname = "qsp";
+  version = "0-unstable-2024-11-27";
+  __structuredAttrs = true;
+  strictDeps = true;
+  src = fetchFromGitHub {
+    owner = "QSPFoundation";
+    repo = "qsp";
+    rev = "f6ede7f8756e49604de056fcbdfe99fa4abd4812";
+    hash = "sha256-MoNam2IFnLpk02tKp+lkl4l+mBiaWNPhFc3/n4zUHcw=";
+  };
+  # Backport the upstream math-library check so consumers can link libqsp.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'target_link_libraries(qsp PRIVATE oniguruma::onig)' \
+      'target_link_libraries(qsp PRIVATE oniguruma::onig)
+    include(CheckLibraryExists)
+    check_library_exists(m floor "" QSP_HAVE_LIBM)
+    if(QSP_HAVE_LIBM)
+      target_link_libraries(qsp PRIVATE m)
+    endif()'
+  '';
+
+  buildInputs = [ oniguruma ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  cmakeFlags = [
+    (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true)
+    # This revision calls callbacks declared with an unspecified parameter list.
+    (lib.cmakeFeature "CMAKE_C_STANDARD" "17")
+  ];
+  meta = {
+    description = "QuestSoft game engine";
+    homepage = "https://qsp.org/";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.JohnMolotov ];
+  };
+}
