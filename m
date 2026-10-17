From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-navi: init at 0.2.3
Date: Sat, 17 Oct 2026 13:58:10 +0000
Message-ID: <575272.patch.a9736956752d@nixpkgs.nixlore.dev>
In-Reply-To: <575272@nixpkgs.nixlore.dev>
References: <575272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575272/commits/a9736956752d91782b2b7bbb4eb3ea5648647133
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jj` is left to the user's `PATH` rather than wrapped in, so `navi` drives
the same jj the user runs.

Assisted-by: Claude Code (Opus 5.5)
---
 pkgs/by-name/jj/jj-navi/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-navi/package.nix

diff --git a/pkgs/by-name/jj/jj-navi/package.nix b/pkgs/by-name/jj/jj-navi/package.nix
new file mode 100644
index 000000000000..1308ab741f09
--- /dev/null
+++ b/pkgs/by-name/jj/jj-navi/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  jujutsu,
+  git,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jj-navi";
+  version = "0.2.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "eersnington";
+    repo = "jj-navi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IRjQnEi32XBn/AH6vsH6DwMS/qiLsaOTOIIJb1l3XvY=";
+  };
+
+  cargoHash = "sha256-MtmVEacT9cn1wpd+bTGX/Ba2pc7rtn1ibTnt4+xlE5M=";
+
+  nativeCheckInputs = [
+    jujutsu
+    git
+    writableTmpDirAsHomeHook
+  ];
+
+  # The tests compare against plain output, so the decoration Nix's builder pty
+  # triggers has to go: NO_COLOR drops the color, TERM=dumb the hyperlink.
+  preCheck = ''
+    export NO_COLOR=1 TERM=dumb
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Workspace navigation and management for Jujutsu";
+    homepage = "https://github.com/eersnington/jj-navi";
+    changelog = "https://github.com/eersnington/jj-navi/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "navi";
+    maintainers = with lib.maintainers; [ cohei ];
+  };
+})
