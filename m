From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tangled-knot: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:44 +0000
Message-ID: <605737.patch.73b074537f94@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/73b074537f9463b0718f092bc1ea57c93d95ac5a
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 pkgs/by-name/ta/tangled-knot/package.nix | 93 ++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-knot/package.nix

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
new file mode 100644
index 000000000000..3edcfbb623ff
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -0,0 +1,93 @@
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
+  # The LFS conformance test requires scutiger's git-lfs-transfer, which is not packaged
+  env.KNOT_LFS_CONFORMANCE = "skip";
+
+  # Tests start servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(\\d+\\.\\d+\\.\\d+)$"
+      ];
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
