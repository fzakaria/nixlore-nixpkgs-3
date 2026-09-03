From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] korrosync: init at 0.4.0
Date: Thu, 03 Sep 2026 18:04:43 +0000
Message-ID: <559612.patch.c3c1398378d8@nixpkgs.nixlore.dev>
In-Reply-To: <559612@nixpkgs.nixlore.dev>
References: <559612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559612/commits/c3c1398378d866f8f55fab3f07329eb35a5b6667
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude <noreply@anthropic.com>
---
 pkgs/by-name/ko/korrosync/package.nix | 77 +++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ko/korrosync/package.nix

diff --git a/pkgs/by-name/ko/korrosync/package.nix b/pkgs/by-name/ko/korrosync/package.nix
new file mode 100644
index 000000000000..8870ad208375
--- /dev/null
+++ b/pkgs/by-name/ko/korrosync/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  openssl,
+  apple-sdk,
+
+  # nativeCheckInputs
+  addBinToPathHook,
+  versionCheckHook,
+  cacert,
+
+  withTls ? false,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "korrosync";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "szaffarano";
+    repo = "korrosync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ubGOQ6JM9wo5428Yf1F1K+nllG9EDQBrBx4yr6PMPG0=";
+  };
+
+  cargoHash = "sha256-3oMPREUWwKNEeaf8FdWHdjPMLU5xMSMzxKrmrhU+iko=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  buildFeatures = lib.optional withTls "tls";
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    cacert
+    versionCheckHook
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # reqwest panics when it can't query the system proxy settings in the sandbox
+    "--skip=cli_should_start_server"
+    "--skip=main_should_start_server"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/szaffarano/korrosync/releases/tag/${finalAttrs.src.tag}";
+    description = "KOReader Sync Server";
+    homepage = "https://github.com/szaffarano/korrosync";
+    license = lib.licenses.mit;
+    mainProgram = "korrosync";
+    maintainers = with lib.maintainers; [ shymega ];
+    platforms = lib.platforms.unix ++ lib.platforms.darwin;
+  };
+})
