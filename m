From: "yasunori0418" <yasunori.kirin0418@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sara: init at 0.12.9
Date: Tue, 28 Jul 2026 17:27:50 +0000
Message-ID: <546763.patch.886c7f8e75c0@nixpkgs.nixlore.dev>
In-Reply-To: <546763@nixpkgs.nixlore.dev>
References: <546763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546763/commits/886c7f8e75c05a3894c65711c3d5925bf4518e04
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SARA manages architecture documents and requirements as an interconnected
knowledge graph, using plain Markdown files with YAML frontmatter as the
single source of truth for traceability between requirements, design and
implementation.

The repository is a Cargo workspace tagging sara-cli, sara-core and
sara-mcp separately; this packages the CLI, which provides the sara
binary and embeds the MCP server as `sara mcp`.

https://github.com/cledouarec/sara/blob/sara-cli-v0.12.9/sara-cli/CHANGELOG.md

Assisted-by: Claude Code (Opus 5)
---
 pkgs/by-name/sa/sara/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/sa/sara/package.nix

diff --git a/pkgs/by-name/sa/sara/package.nix b/pkgs/by-name/sa/sara/package.nix
new file mode 100644
index 000000000000..880a128dc810
--- /dev/null
+++ b/pkgs/by-name/sa/sara/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sara";
+  version = "0.12.9";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cledouarec";
+    repo = "sara";
+    tag = "sara-cli-v${finalAttrs.version}";
+    hash = "sha256-O6lipnEPIvrYdneT6OMOf2ZytacuOj/KuxmhY/U+xMM=";
+  };
+
+  cargoHash = "sha256-vgEBIHyxQp76BGLpQbXd7R7H/bufW2mjmMMBp8LhB/Q=";
+
+  # The CLI integration tests shell out to `git` to build fixture repositories.
+  nativeCheckInputs = [ git ];
+
+  checkFlags = [
+    # Asserts that the working directory is a git repository, which only holds
+    # when running from an upstream checkout rather than an unpacked tarball.
+    "--skip=repository::git::tests::test_is_git_repo"
+  ];
+
+  # buildRustPackage sets RUST_LOG to an empty string, which
+  # EnvFilter::try_from_default_env() accepts as an empty filter and silences
+  # the warnings the stderr logging tests assert on.
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # sara-cli, sara-core and sara-mcp are tagged separately in this
+      # repository, only follow the CLI which provides the `sara` binary.
+      "--version-regex"
+      "sara-cli-v([0-9.]+)"
+    ];
+  };
+
+  meta = {
+    description = "Manage architecture documents and requirements as a knowledge graph";
+    homepage = "https://embedded-leadership.com/projects/sara/";
+    changelog = "https://github.com/cledouarec/sara/blob/sara-cli-v${finalAttrs.version}/sara-cli/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yasunori0418 ];
+    mainProgram = "sara";
+    platforms = lib.platforms.unix;
+  };
+})
