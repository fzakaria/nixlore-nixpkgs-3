From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] tangled-knot: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:44 +0000
Message-ID: <605737.patch.027ad57bf7b8@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/027ad57bf7b81c3bf2844a4a21999c8d4c6a7122
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220844.FnMJU1mRkxpdK-TPq-lIz59TkaEYSO1Mrp6FiZiMFsQ@z>

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 pkgs/by-name/ta/tangled-knot/package.nix | 87 ++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-knot/package.nix

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
new file mode 100644
index 000000000000..2a363b41ffd0
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromTangled,
+  pkg-config,
+  aws-lc,
+  zstd,
+  rust-jemalloc-sys,
+  sqlite,
+  cacert,
+  gitMinimal,
+  git-lfs,
+  openssh,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+
+  withKnotMigrate ? stdenv.hostPlatform.isLinux,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tangled-knot";
+  version = "1.20.2";
+  __structuredAttrs = true;
+
+  src = fetchFromTangled {
+    did = "did:plc:j5hmlfdrwkvtxm7cjmu7j2is";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k5qfFx6arXOLVx1lVnzSVZtUfaUL87HK6mlVwbRJ2/Y=";
+  };
+
+  cargoHash = "sha256-5aLpTKwO720S/9WROkh/mLcqHLpve8eSUsMTm/h5fHM=";
+
+  cargoBuildFlags = [
+    "--package"
+    "knot-server"
+  ]
+  ++ lib.optionals withKnotMigrate [
+    "--package"
+    "knot-migrate"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+    rust-jemalloc-sys
+  ]
+  ++ lib.optionals withKnotMigrate [
+    sqlite
+  ];
+
+  cargoTestFlags =
+    finalAttrs.cargoBuildFlags ++ lib.optionals stdenv.hostPlatform.isLinux [ "--package=knot-*" ];
+
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    git-lfs
+    openssh # ssh-keygen
+  ];
+
+  # Tests start servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];
+    };
+  };
+
+  meta = {
+    description = "Git server for Tangled, the code hosting platform based on ATProto";
+    homepage = "https://tangled.org/tangled.org/core";
+    changelog = "https://tangled.org/tangled.org/core/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    mainProgram = "knot-server";
+    platforms = lib.platforms.unix;
+  };
+})
