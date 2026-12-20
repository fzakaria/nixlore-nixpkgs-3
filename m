From: "Gareth Davidson" <gaz@bitplane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rars-cli: init at 0.13.5
Date: Sun, 20 Dec 2026 08:08:06 +0000
Message-ID: <604977.patch.ade3b1be5913@nixpkgs.nixlore.dev>
In-Reply-To: <604977@nixpkgs.nixlore.dev>
References: <604977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604977/commits/ade3b1be591345b2fbe6117675aaa14c19334a1f
X-GitHub-Login: bitplane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220080806.wtApV5n5gYwB2ALKr82_HMptR7fETwLcoYiJ8a40z4w@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ra/rars-cli/package.nix | 69 ++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ra/rars-cli/package.nix

diff --git a/pkgs/by-name/ra/rars-cli/package.nix b/pkgs/by-name/ra/rars-cli/package.nix
new file mode 100644
index 000000000000..c8ac2e598bec
--- /dev/null
+++ b/pkgs/by-name/ra/rars-cli/package.nix
@@ -0,0 +1,69 @@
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
+  version = "0.13.5";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    unpack = false;
+    hash = "sha256-RK5n9we4C6dbwU0tIpI4VVKn2XQmFFFJ1WlfNtIULE4=";
+  };
+
+  cargoHash = "sha256-Pb/mgY67zCraocWsge+7H50M+6IvNY032fpOPjNGkUg=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  nativeCheckInputs = [ python3 ];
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
