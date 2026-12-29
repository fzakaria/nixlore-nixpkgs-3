From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdroots: init at 0.4.3
Date: Tue, 29 Dec 2026 10:05:29 +0000
Message-ID: <608867.patch.4a9ce1d910f3@nixpkgs.nixlore.dev>
In-Reply-To: <608867@nixpkgs.nixlore.dev>
References: <608867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608867/commits/4a9ce1d910f3be8c0e1655350ab981fa554d3885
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
index 000000000000..ef8d512209f9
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
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "martintrojer";
+    repo = "mdroots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CRHGZW81WGbRKLUwstgGdJCHwdYvngoCe441L2jNctA=";
+  };
+
+  cargoHash = "sha256-BGt/fUKqcbwRQHdnaQiE8ZtNER7hBJekdQjauyZ+d1M=";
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
