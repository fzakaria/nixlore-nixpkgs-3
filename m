From: "Mark Ellis" <m@rkellis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meta-cli: init at 0.4.2
Date: Fri, 01 Jan 2027 12:32:12 +0000
Message-ID: <610131.patch.bc65d546d606@nixpkgs.nixlore.dev>
In-Reply-To: <610131@nixpkgs.nixlore.dev>
References: <610131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610131/commits/bc65d546d6064aef54f306ff4264f7a7be771af7
X-GitHub-Login: markwellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101123212.HBXI40fndIUe25AC9OX_StNNVW2q3Itd-JfVnM2TZTI@z>

Assisted-by: OpenAI Codex (gpt-6.3-astra)
---
 pkgs/by-name/me/meta-cli/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/me/meta-cli/package.nix

diff --git a/pkgs/by-name/me/meta-cli/package.nix b/pkgs/by-name/me/meta-cli/package.nix
new file mode 100644
index 000000000000..b2d3d3d3dc80
--- /dev/null
+++ b/pkgs/by-name/me/meta-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+  gitMinimal,
+  procps,
+  util-linuxMinimal,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "meta-cli";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "gitkb";
+    repo = "meta";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zyTKsM0z6cbyXXddhUU9j/aI5k62rORL6QAvPFPJ4RM=";
+  };
+
+  cargoHash = "sha256-f8IPjQ/KwXsae6nnVV8krGY1qfgC82nNo4KPaa9FCPs=";
+
+  postPatch = ''
+    # The CLI embeds the build time in its version output.
+    substituteInPlace meta_cli/build.rs \
+      --replace-fail 'chrono::Utc::now()' "chrono::DateTime::from_timestamp($SOURCE_DATE_EPOCH, 0).unwrap()"
+
+    # The test sandboxes reset PATH to FHS directories.
+    substituteInPlace meta_cli/{src,tests}/*.rs \
+      --replace-quiet /usr/bin:/bin "$PATH" \
+      --replace-quiet /usr/bin/touch "$(command -v touch)"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zstd ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    procps
+    util-linuxMinimal
+  ];
+
+  # Requires the upstream Git index.
+  checkFlags = [ "--skip=every_fact_has_one_source_in_each_enabled_group" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Manage multiple Git repositories as a single workspace";
+    homepage = "https://github.com/gitkb/meta";
+    changelog = "https://github.com/gitkb/meta/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "meta";
+    maintainers = [ lib.maintainers.markwellis ];
+  };
+})
