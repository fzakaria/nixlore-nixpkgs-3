From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] any2nix-cli: init at 0.1.4
Date: Fri, 25 Dec 2026 20:02:32 +0000
Message-ID: <607358.patch.0c8b22b3f9c4@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/0c8b22b3f9c4bdfc0eb857a9a62effdbd4044946
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-cli/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-cli/package.nix

diff --git a/pkgs/by-name/an/any2nix-cli/package.nix b/pkgs/by-name/an/any2nix-cli/package.nix
new file mode 100644
index 000000000000..60fc530c6ef7
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromTangled,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-cli";
+  version = "0.1.4";
+  __structuredAttrs = true;
+  src = fetchFromTangled {
+    did = "did:plc:6apx5fp53feyw3wp45cs3qm3";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-nL07U3D3TS6gz1/yRVrk7Zb7hHdDEB4vVBuRHLlA2xo=";
+  };
+  cargoHash = "sha256-hkk5gnRl+H/RxrbTAouqDqZhv8yttbWXwFD/F01JdIg=";
+  buildAndTestSubdir = "any2nix-cli";
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/any2nix --man > any2nix.1
+    installManPage any2nix.1
+    installShellCompletion --cmd any2nix \
+      --bash <($out/bin/any2nix --completions bash) \
+      --zsh <($out/bin/any2nix --completions zsh) \
+      --fish <($out/bin/any2nix --completions fish)
+  '';
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=${finalAttrs.pname}-v(.*)" ];
+  };
+  meta = {
+    description = "Command-line interface for translating from various formats to Nix";
+    homepage = "https://tangled.org/gs-101.dev/any2nix";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix";
+    maintainers = with lib.maintainers; [
+      gs-101
+    ];
+  };
+})
