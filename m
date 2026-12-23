From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xberg-cli: init at 1.5.5
Date: Wed, 23 Dec 2026 23:27:00 +0000
Message-ID: <606699.patch.004cab187379@nixpkgs.nixlore.dev>
In-Reply-To: <606699@nixpkgs.nixlore.dev>
References: <606699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606699/commits/004cab18737964297ffe4ec451fa1ac4e0557144
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (claude-opus-5-5)
---
 pkgs/by-name/xb/xberg-cli/package.nix | 125 ++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/xb/xberg-cli/package.nix

diff --git a/pkgs/by-name/xb/xberg-cli/package.nix b/pkgs/by-name/xb/xberg-cli/package.nix
new file mode 100644
index 000000000000..90ead01f8dd8
--- /dev/null
+++ b/pkgs/by-name/xb/xberg-cli/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installAgentSkills,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+  aws-lc,
+  leptonica,
+  libheif,
+  onnxruntime,
+  sqlite,
+  tesseract,
+  zlib,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xberg-cli";
+  version = "1.5.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xberg-io";
+    repo = "xberg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7EBNyQ37XCl0P0nPpRnL2vsoCKjDZCOj64dJ7iGFJxQ=";
+  };
+
+  cargoHash = "sha256-IrMgh3uLDFqxj2TOv5nnhV38LDSBzs7i/DJIAxirUFQ=";
+
+  cargoBuildFlags = [ "--package=xberg-cli" ];
+  # Integration tests need the test_documents submodule
+  cargoTestFlags = [
+    "--package=xberg-cli"
+    "--bins"
+  ];
+
+  # Upstream's release feature set, linking system Tesseract
+  buildFeatures = [
+    "api"
+    "mcp"
+    "mcp-http"
+    "heic"
+    "ort-dynamic"
+    "xberg/tesseract-dynamic"
+  ];
+
+  # libz-sys links the shared zlib
+  postPatch = ''
+    substituteInPlace crates/xberg-libwpd/build.rs \
+      --replace-fail 'rustc-link-lib=static=z' 'rustc-link-lib=z'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    installAgentSkills
+    installShellFiles
+  ];
+
+  buildInputs = [
+    aws-lc
+    leptonica
+    libheif
+    sqlite
+    # xberg downloads checksum-pinned tessdata at runtime
+    (tesseract.override { enableLanguages = [ ]; })
+    zlib
+    zstd
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+    # Tree-sitter grammars are downloaded at runtime
+    TSLP_OFFLINE = "1";
+  };
+
+  checkFlags = [
+    # Races: checks each worker's addresses before the other workers have exited
+    "--skip=large_blocks::tests::mapped_buffers_released_on_other_threads_leave_no_entries"
+  ];
+
+  # An empty RUST_LOG from buildRustPackage disables the CLI's default log level
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  # The tree also contains development skills and per-agent copies
+  dontInstallAgentSkills = true;
+
+  # ort-dynamic loads ONNX Runtime from $out/lib
+  postInstall = ''
+    mkdir -p $out/lib
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
+
+    for skill in skills/*/; do
+      installSkill "$skill"
+    done
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd xberg \
+      --bash <($out/bin/xberg completions bash) \
+      --fish <($out/bin/xberg completions fish) \
+      --zsh <($out/bin/xberg completions zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extract text, tables, metadata and images from documents";
+    homepage = "https://xberg.io";
+    changelog = "https://github.com/xberg-io/xberg/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Shrub24 ];
+    mainProgram = "xberg";
+    platforms = lib.platforms.unix;
+  };
+})
