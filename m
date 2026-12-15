From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ai-usagebar: init at 1.59.0
Date: Tue, 15 Dec 2026 19:41:09 +0000
Message-ID: <602920.patch.88f4dcf3c109@nixpkgs.nixlore.dev>
In-Reply-To: <602920@nixpkgs.nixlore.dev>
References: <602920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602920/commits/88f4dcf3c10969d443e672bf0a6c1434719242f3
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on upstream's nix/package.nix:
https://github.com/akitaonrails/ai-usagebar/blob/v1.59.0/nix/package.nix

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/ai/ai-usagebar/package.nix | 99 +++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/ai/ai-usagebar/package.nix

diff --git a/pkgs/by-name/ai/ai-usagebar/package.nix b/pkgs/by-name/ai/ai-usagebar/package.nix
new file mode 100644
index 000000000000..ff09b48f7637
--- /dev/null
+++ b/pkgs/by-name/ai/ai-usagebar/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gnutar,
+  jq,
+  makeWrapper,
+  nasm,
+  nix-update-script,
+  pkg-config,
+  procps,
+  runCommand,
+  sqlite,
+  versionCheckHook,
+  xdg-utils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ai-usagebar";
+  version = "1.59.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "akitaonrails";
+    repo = "ai-usagebar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g3k/0mmsgBNwD0MotEWY43hxhEs0cunvo+jsYmAG4jc=";
+  };
+
+  cargoHash = "sha256-2CQzNBCkqC2m+DjeFuzdxycYfSTG127kvsf032OWT+s=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
+
+  # cargoSetupHook disables libsqlite3-sys' bundled SQLite.
+  buildInputs = [ sqlite ];
+
+  postPatch = ''
+    # The cross-platform Claude Desktop archive tests invoke tar directly.
+    substituteInPlace src/claude_desktop/app.rs \
+      --replace-fail '"/usr/bin/tar"' '"${lib.getExe gnutar}"'
+  '';
+
+  postInstall = ''
+    # Without the optional Linux tray feature, this binary is only a stub.
+    rm "$out/bin/ai-usagebar-tray"
+
+    install -Dm644 config.example.toml "$out/share/ai-usagebar/config.example.toml"
+
+    for program in ai-usagebar ai-usagebar-tui; do
+      wrapProgram "$out/bin/$program" \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            procps
+            xdg-utils
+          ]
+        }"
+    done
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke =
+      runCommand "ai-usagebar-smoke-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            jq
+          ];
+        }
+        ''
+          export HOME="$TMPDIR/home"
+          mkdir -p "$HOME"
+
+          ai-usagebar --help > /dev/null
+          ai-usagebar-tui --help > /dev/null
+          ai-usagebar vendors --json | jq -e '.vendors | type == "array" and length > 0'
+          touch "$out"
+        '';
+  };
+
+  meta = {
+    description = "CLI and TUI for tracking AI plan usage, with Waybar integration";
+    homepage = "https://github.com/akitaonrails/ai-usagebar";
+    changelog = "https://github.com/akitaonrails/ai-usagebar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dyegoaurelio ];
+    mainProgram = "ai-usagebar";
+    platforms = lib.platforms.linux;
+  };
+})
