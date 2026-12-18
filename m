From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tangled-cli: init at 0.1.0
Date: Fri, 18 Dec 2026 11:03:48 +0000
Message-ID: <604155.patch.bf13fe1e48bf@nixpkgs.nixlore.dev>
In-Reply-To: <604155@nixpkgs.nixlore.dev>
References: <604155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604155/commits/bf13fe1e48bf0639f7b4a41eb6349ea8f120e36e
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangled-cli/package.nix | 77 +++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-cli/package.nix

diff --git a/pkgs/by-name/ta/tangled-cli/package.nix b/pkgs/by-name/ta/tangled-cli/package.nix
new file mode 100644
index 000000000000..7cc2604abfef
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-cli/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  rustPackages_1_100,
+  fetchFromTangled,
+  pkg-config,
+  aws-lc,
+  cacert,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+# tangled-sdk overflows the query depth limit with rustc 1.99
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tangled-cli";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromTangled {
+    did = "did:plc:j5hmlfdrwkvtxm7cjmu7j2is";
+    tag = "cli-v${finalAttrs.version}";
+    hash = "sha256-lEAKVEA6cCJab7mq4MaxKnunr6sYRS87QHDFXY0hxpk=";
+  };
+
+  cargoHash = "sha256-qtWNeNvYx1h0VozVropwbPbzhNKmTmIwxKA12AKJ2V4=";
+
+  cargoBuildFlags = [
+    "--package"
+    "tangled-cli"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  nativeCheckInputs = [
+    cacert
+    writableTmpDirAsHomeHook
+  ];
+
+  # Tests start wiremock servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    generate() { HOME=$TMPDIR "$out/bin/tangled" __generate "$@"; }
+    for shell in bash zsh fish; do
+      generate completions "$shell" completions
+    done
+    installShellCompletion --cmd tangled \
+      --bash completions/tangled.bash \
+      --zsh completions/_tangled \
+      --fish completions/tangled.fish
+    generate man man
+    installManPage man/*
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=cli-v(.*)" ];
+  };
+
+  meta = {
+    description = "Work with Tangled repositories, issues and pull requests from the terminal";
+    homepage = "https://tangled.org/tangled.org/core";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    mainProgram = "tangled";
+  };
+})
