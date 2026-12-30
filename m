From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgp-dump: init at 0.3.0
Date: Wed, 30 Dec 2026 08:21:06 +0000
Message-ID: <609334.patch.f3d841565880@nixpkgs.nixlore.dev>
In-Reply-To: <609334@nixpkgs.nixlore.dev>
References: <609334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609334/commits/f3d8415658806322b7aa04738d67470168d14e1b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pg/pgp-dump/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgp-dump/package.nix

diff --git a/pkgs/by-name/pg/pgp-dump/package.nix b/pkgs/by-name/pg/pgp-dump/package.nix
new file mode 100644
index 000000000000..582ba171fc74
--- /dev/null
+++ b/pkgs/by-name/pg/pgp-dump/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pgp-dump";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rpgp";
+    repo = "cli";
+    tag = "pgp-dump-v${finalAttrs.version}";
+    hash = "sha256-rGIHquQyhc2lSCS8Gor32J5IS4Znr93svjeeM3ToK+0=";
+  };
+
+  cargoHash = "sha256-VsS+mDGD66kxwDxKEy6oXIty11vE6KyPGsQrOhaUMhs=";
+
+  cargoBuildFlags = [
+    "--package"
+    "pgp-dump"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "pgp-dump"
+    "--package"
+    "pgp-json"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=pgp-dump-v(.*)" ];
+  };
+
+  meta = {
+    description = "Inspect OpenPGP data, packet by packet and byte by byte";
+    longDescription = ''
+      pgp-dump is a CLI tool built on rPGP that inspects OpenPGP keys,
+      signatures, and encrypted messages packet by packet and byte by byte,
+      with support for OpenPGP v6 and post-quantum cryptography.
+    '';
+    homepage = "https://github.com/rpgp/cli";
+    changelog = "https://github.com/rpgp/cli/releases/tag/pgp-dump-v${finalAttrs.version}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "pgp-dump";
+  };
+})
