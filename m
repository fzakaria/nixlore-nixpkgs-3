From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdroots: init at 0.4.2
Date: Tue, 29 Dec 2026 10:05:29 +0000
Message-ID: <608867.patch.77045b091dbf@nixpkgs.nixlore.dev>
In-Reply-To: <608867@nixpkgs.nixlore.dev>
References: <608867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608867/commits/77045b091dbfac445323ec4a972b4872edf2fd95
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Neon)
---
 pkgs/by-name/md/mdroots/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/md/mdroots/package.nix

diff --git a/pkgs/by-name/md/mdroots/package.nix b/pkgs/by-name/md/mdroots/package.nix
new file mode 100644
index 000000000000..97a261ca900d
--- /dev/null
+++ b/pkgs/by-name/md/mdroots/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  sqlite,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdroots";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "martintrojer";
+    repo = "mdroots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W+iscm+Doytsl4jlU6tyiVEyb8OFZDYO/S6HcTOuGFs=";
+  };
+
+  cargoHash = "sha256-uYJr3V962ofVgSMxa97pQqIY4sdNsdbk+Vxi8aUBi8Q=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ sqlite ];
+
+  cargoBuildFlags = [
+    "--package"
+    "mdroots-cli"
+    "--bin"
+    "mdroots"
+  ];
+
+  # Integration tests write large filesystem fixtures and spawn git; full suite runs in upstream CI.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Markdown and org language server and CLI with zero-config root discovery";
+    homepage = "https://github.com/martintrojer/mdroots";
+    changelog = "https://github.com/martintrojer/mdroots/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "mdroots";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
