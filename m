From: "klein.c" <kleindotc@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxc: init at v1.1.0
Date: Fri, 18 Dec 2026 23:35:50 +0000
Message-ID: <604449.patch.d0c246805364@nixpkgs.nixlore.dev>
In-Reply-To: <604449@nixpkgs.nixlore.dev>
References: <604449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604449/commits/d0c2468053642d14c8e4734ae83f740edcf98fa3
X-GitHub-Login: 0x7A6B2E63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: klein.c <kleindotc@proton.me>
---
 pkgs/by-name/zx/zxc/package.nix | 79 +++++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/zx/zxc/package.nix

diff --git a/pkgs/by-name/zx/zxc/package.nix b/pkgs/by-name/zx/zxc/package.nix
new file mode 100644
index 000000000000..7b382a2d15d5
--- /dev/null
+++ b/pkgs/by-name/zx/zxc/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  pkg-config,
+  makeWrapper,
+  less,
+  gnugrep,
+  bash,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zxc";
+  version = "1.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hellobertrand";
+    repo = "zxc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JNYs9sk+aTZO0j0S7Jqu8ITslJmSLrLF1Wc7PCleC28=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    makeWrapper
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DZXC_NATIVE_ARCH=OFF"
+    "-DZXC_INSTALL=ON"
+  ];
+
+  # zxcless / zxcgrep resolve less, grep, sh and zxc vía PATH.
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+    for prog in zxcless zxcgrep; do
+      wrapProgram "$out/bin/$prog" \
+       --prefix PATH : ${
+         lib.makeBinPath [
+           less
+           gnugrep
+           bash
+         ]
+       }:$out/bin
+    done
+  '';
+
+  doCheck = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Lossless compression C library built for ultra-fast decode (faster than LZ4 at better ratios)";
+    homepage = "https://github.com/hellobertrand/zxc";
+    changelog = "https://github.com/hellobertrand/zxc/releases/tag/v${finalAttrs.version}";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ _0x7A6B2E63 ];
+    mainProgram = "zxc";
+    pkgConfigModules = [ "libzxc" ];
+  };
+})
