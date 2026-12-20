From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rscue: init at 0.18.0-unstable-2026-12-13
Date: Sun, 20 Dec 2026 17:10:12 +0000
Message-ID: <605126.patch.656f9d676efe@nixpkgs.nixlore.dev>
In-Reply-To: <605126@nixpkgs.nixlore.dev>
References: <605126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605126/commits/656f9d676efecf46a06faeb90ac7ec5e589836fb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rscue/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/rs/rscue/package.nix

diff --git a/pkgs/by-name/rs/rscue/package.nix b/pkgs/by-name/rs/rscue/package.nix
new file mode 100644
index 000000000000..ea00d135df9d
--- /dev/null
+++ b/pkgs/by-name/rs/rscue/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  rustPackages_1_100,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  gitMinimal,
+  nix-update-script,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rscue";
+  version = "0.18.0-unstable-2026-12-13";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "rawkode";
+    repo = "rscue";
+    rev = "fa1cf61f50ca816fad6a5f4ce39aab1af0267997";
+    hash = "sha256-vuNfFcEg+HW86OqET8ipkOrJndfbLWi8KmcsggrYlNM=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      crates/loader/tests/credential_helper_exec.rs \
+      crates/loader/tests/registry_auth.rs \
+      --replace-fail ':/usr/bin:/bin' ":$(dirname "$(type -P cat)")"
+  '';
+
+  cargoHash = "sha256-1FvlSyNcOYZ2/FZdb1J9TU7SCdSqkq+ELitDl2Sb+/M=";
+
+  cargoBuildFlags = [
+    "-p"
+    "rscue-cli"
+  ];
+
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude"
+    "rscue-conformance"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  # Isolates each test in its own process to avoid ETXTBSY races when parallel
+  # tests write and execute temporary shell scripts.
+  useNextest = true;
+
+  # nextest's libtest emulation takes `--skip PATTERN`, not `--skip=`
+  checkFlags = [
+    # Requires network
+    "--skip"
+    "get_reports_an_unresolvable_registry_host"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, standalone Rust implementation of the CUE configuration language evaluator, validator, exporter, and CLI";
+    homepage = "https://github.com/rawkode/rscue";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rscue";
+  };
+})
