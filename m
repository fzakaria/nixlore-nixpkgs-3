From: "Gareth Davidson" <gaz@bitplane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rars-cli: init at 0.13.6
Date: Sun, 20 Dec 2026 08:08:06 +0000
Message-ID: <604977.patch.74d208a81d1f@nixpkgs.nixlore.dev>
In-Reply-To: <604977@nixpkgs.nixlore.dev>
References: <604977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604977/commits/74d208a81d1f510d9043f6f00de8b36763905130
X-GitHub-Login: bitplane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ra/rars-cli/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ra/rars-cli/package.nix

diff --git a/pkgs/by-name/ra/rars-cli/package.nix b/pkgs/by-name/ra/rars-cli/package.nix
new file mode 100644
index 000000000000..63efb41feb80
--- /dev/null
+++ b/pkgs/by-name/ra/rars-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  installShellFiles,
+  python3,
+  tzdata,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rars-cli";
+  version = "0.13.6";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    unpack = false;
+    hash = "sha256-r8wDv8v1Z/5g8JDSiJ2GXwf4Bvhl+Y2TcLSKbrmIOzM=";
+  };
+
+  cargoHash = "sha256-3SWQ8t+0vUi9ZEBDb5wnFmuNoUwU49CO9/2f4D7Z5N8=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  nativeCheckInputs = [ python3 ] ++ lib.optional stdenv.hostPlatform.isDarwin python3.pkgs.xattr;
+  env.TZDIR = "${tzdata}/share/zoneinfo";
+
+  # The CLI tests use fixtures from the sibling library crate.
+  prePatch = ''
+    ln -s "$cargoDepsCopy"/source-registry-*/rars-* ../rars
+  '';
+
+  postInstall = ''
+    installManPage man/*.1
+    installShellCompletion --cmd rars \
+      --bash completions/rars.bash \
+      --fish completions/rars.fish \
+      --zsh completions/_rars
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    pushd "$TMPDIR"
+    echo "Nixpkgs" > sample.txt
+    "$out/bin/rars" a sample.rar sample.txt
+    "$out/bin/unrars" t sample.rar
+    "$out/bin/rars" x sample.rar out/
+    cmp sample.txt out/sample.txt
+    popd
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url"
+      "https://crates.io/api/v1/crates/rars-cli"
+    ];
+  };
+
+  meta = {
+    description = "Create, extract, test and repair RAR archives";
+    homepage = "https://github.com/bitplane/rars";
+    changelog = "https://github.com/bitplane/rars/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.bitplane ];
+    mainProgram = "rars";
+  };
+})
