From: "Arda" <92547806+aesxsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fulgur: init at 0.1.0
Date: Wed, 30 Dec 2026 19:26:19 +0000
Message-ID: <609541.patch.1ba4be0ec5d3@nixpkgs.nixlore.dev>
In-Reply-To: <609541@nixpkgs.nixlore.dev>
References: <609541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609541/commits/1ba4be0ec5d3130ed26b4a5986c72232020fdfcf
X-GitHub-Login: aesxsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fulgur/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fu/fulgur/package.nix

diff --git a/pkgs/by-name/fu/fulgur/package.nix b/pkgs/by-name/fu/fulgur/package.nix
new file mode 100644
index 000000000000..e5c60bf8e70f
--- /dev/null
+++ b/pkgs/by-name/fu/fulgur/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  ninja,
+  pkg-config,
+  libarchive,
+  testers,
+  nix-update-script,
+  fulgur,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fulgur";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/aesxsc/fulgur/releases/download/v${finalAttrs.version}/fulgur-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MoIPwx8y6g7/ARSQsmTIcfsUv9jyqSjXHTGbRSBLFMQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libarchive
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    (lib.cmakeBool "FULGUR_BUILD_CLI" true)
+    (lib.cmakeBool "FULGUR_ARCHIVE" true)
+    (lib.cmakeBool "FULGUR_CUDA" false)
+    (lib.cmakeBool "BUILD_TESTING" false)
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = fulgur;
+      command = "fulgur --version";
+      version = "fulgur ${finalAttrs.version}";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Lossless GPU and CPU compressor for files, streams, and directories";
+    homepage = "https://github.com/aesxsc/fulgur";
+    changelog = "https://github.com/aesxsc/fulgur/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    mainProgram = "fulgur";
+    platforms = lib.platforms.unix;
+  };
+})
