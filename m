From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-keystore: init at 0.2.1
Date: Mon, 14 Dec 2026 05:34:42 +0000
Message-ID: <602191.patch.7bf2b43d6e0f@nixpkgs.nixlore.dev>
In-Reply-To: <602191@nixpkgs.nixlore.dev>
References: <602191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602191/commits/7bf2b43d6e0f763829828e98318bffe83b43a7e3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-keystore/package.nix | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/se/sequoia-keystore/package.nix

diff --git a/pkgs/by-name/se/sequoia-keystore/package.nix b/pkgs/by-name/se/sequoia-keystore/package.nix
new file mode 100644
index 000000000000..c1894a49c289
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-keystore/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  pkg-config,
+  pcsclite,
+  tpm2-tss,
+  nettle,
+  capnproto,
+  nix-update-script,
+  sequoia-chameleon-gnupg,
+  versionCheckHook,
+  withTpm ? true,
+  withPcsc ? true,
+  withPkcs11 ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sequoia-keystore";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-keystore";
+    tag = "server/v${finalAttrs.version}";
+    hash = "sha256-wZJZH7Ki+7ONdvFk4sBhetdX9d3CychOcgXINNoYHmg=";
+  };
+
+  cargoHash = "sha256-ysb1OZp3zPvkRLiielrEcjVxDDt0LCIqpKvuOMgkDGg=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    capnproto
+  ];
+  buildInputs = [
+    nettle
+  ]
+  ++ lib.optionals withTpm [ tpm2-tss ]
+  ++ lib.optionals withPcsc [ pcsclite ];
+
+  cargoBuildFlags = [ "--bin=sequoia-keystore" ];
+  cargoTestFlags = [ "--workspace" ];
+
+  buildFeatures =
+    lib.optionals withTpm [ "tpm" ]
+    ++ lib.optionals withPcsc [ "openpgp-card" ]
+    ++ lib.optionals withPkcs11 [ "cryptoki" ];
+  checkFeatures = finalAttrs.buildFeatures;
+
+  nativeCheckInputs = [ sequoia-chameleon-gnupg ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=server/v([0-9.]+)$" ];
+  };
+
+  meta = {
+    description = "Private key store for Sequoia";
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-keystore";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "sequoia-keystore";
+  };
+})
