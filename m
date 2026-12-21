From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tangled-knot: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:44 +0000
Message-ID: <605737.patch.215e4fc8ada7@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/215e4fc8ada7aa89e97aac6c3b9db4f147c87c37
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220844.PLNUOPO9GIfy6OHx-1PCOf33btd53pv-7hiN1sVoHiA@z>

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 pkgs/by-name/ta/tangled-knot/package.nix | 106 +++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-knot/package.nix

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
new file mode 100644
index 000000000000..5e8488068f0c
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -0,0 +1,106 @@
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
+  checkFlags = [
+    # Timing-dependent: fails when the clients finish before the certificate is swapped twice
+    "--skip=tcp::tls_tests::concurrent_handshakes_survive_a_cert_reload_under_load"
+    # Run the Go interop suite with `go test`, which needs a Go toolchain and network access
+    "--skip=a_knotfeed_consumer_reads_the_ref_records"
+    "--skip=an_indigo_client_consumes_the_firehose"
+    "--skip=fostered_repos_announce_to_firehose"
+    "--skip=indigo_client_reads_and_verifies_whole_knot"
+    "--skip=indigo_client_reads_tickets_and_patches_in_the_org_tangled_shapes"
+    "--skip=indigo_client_resolves_bobs_issue_and_matches_his_attestation_from_the_local_plc"
+    "--skip=seeded_knot_fosters_foreign_repo_verbatim"
+  ];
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
