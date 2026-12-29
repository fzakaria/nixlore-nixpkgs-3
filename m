From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vtmux: init at 3.8a-1
Date: Tue, 29 Dec 2026 08:29:47 +0000
Message-ID: <608843.patch.a72926de280f@nixpkgs.nixlore.dev>
In-Reply-To: <608843@nixpkgs.nixlore.dev>
References: <608843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608843/commits/a72926de280f8229dad7db5ff9ae31c9ceb16234
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Neon)
---
 pkgs/by-name/vt/vtmux/package.nix | 91 +++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/vt/vtmux/package.nix

diff --git a/pkgs/by-name/vt/vtmux/package.nix b/pkgs/by-name/vt/vtmux/package.nix
new file mode 100644
index 000000000000..68986314f856
--- /dev/null
+++ b/pkgs/by-name/vt/vtmux/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  cctools,
+  fetchFromGitHub,
+  fetchurl,
+  gitMinimal,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  zig_0_17,
+}:
+
+let
+  # Must match GHOSTTY_VERSION and GHOSTTY_*_SHA256 in
+  # third_party/libghostty-rs/libghostty-vt-sys/build.rs.
+  ghosttyVersion = "1.1.0";
+
+  ghosttySourceTarball = fetchurl {
+    url = "https://release.files.ghostty.org/libghostty-vt/${ghosttyVersion}/libghostty-vt-${ghosttyVersion}.tar.gz";
+    hash = "sha256-5rx/Epm1fHTGH7+NigXMECl00KhIcx2uVou3o2Lu5XA=";
+  };
+
+  ghosttyDepsTarball = fetchurl {
+    url = "https://release.files.ghostty.org/libghostty-vt/${ghosttyVersion}/libghostty-vt-${ghosttyVersion}-deps.tar.gz";
+    hash = "sha256-pBZaOtFhk6B0Drd9GxN51Dz9kPQtQqib90ziF5TrWsg=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vtmux";
+  version = "3.8a-1";
+
+  src = fetchFromGitHub {
+    owner = "martintrojer";
+    repo = "vtmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EuJGptAy7hjEqt+wO7KK0/vawIv36TiqCowDoMcV9pQ=";
+  };
+
+  cargoHash = "sha256-iPU8nvtYg/tD/thXdF002OlB5FkqkzYl69SS44FzJrQ=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gitMinimal
+    zig_0_17
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+  ];
+
+  # Zig's setup hook overrides configure/build/check/install phases; Cargo
+  # drives Zig via vtmux-ghostty-vt-sys's build.rs instead.
+  dontUseZigConfigure = true;
+  dontUseZigBuild = true;
+  dontUseZigCheck = true;
+  dontUseZigInstall = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "vtmux"
+  ];
+
+  # The integration and oracle test suites require a reference tmux 3.8a build.
+  doCheck = false;
+
+  env = {
+    GHOSTTY_SOURCE_TARBALL = ghosttySourceTarball;
+    GHOSTTY_DEPS_TARBALL = ghosttyDepsTarball;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Drop-in tmux 3.8a replacement in Rust on Ghostty's libghostty-vt";
+    homepage = "https://github.com/martintrojer/vtmux";
+    changelog = "https://github.com/martintrojer/vtmux/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = [
+      lib.licenses.isc
+      lib.licenses.mit
+    ];
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "vtmux";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
