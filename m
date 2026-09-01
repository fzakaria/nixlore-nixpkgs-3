From: "avivsinai" <avivsinai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bkt-bitbucket: init at 0.43.1
Date: Tue, 01 Sep 2026 11:23:19 +0000
Message-ID: <558761.patch.530367d4c725@nixpkgs.nixlore.dev>
In-Reply-To: <558761@nixpkgs.nixlore.dev>
References: <558761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558761/commits/530367d4c725f4bba1fd4289b2ddbcf0eb9375b1
X-GitHub-Login: avivsinai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bk/bkt-bitbucket/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/bk/bkt-bitbucket/package.nix

diff --git a/pkgs/by-name/bk/bkt-bitbucket/package.nix b/pkgs/by-name/bk/bkt-bitbucket/package.nix
new file mode 100644
index 000000000000..6e0ea113851d
--- /dev/null
+++ b/pkgs/by-name/bk/bkt-bitbucket/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "bkt-bitbucket";
+  version = "0.43.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "avivsinai";
+    repo = "bitbucket-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XR9XZpF116/85wNc5xf5gK1R1jTNzSKMHppXHbVKgzU=";
+  };
+
+  vendorHash = "sha256-n0cQyzJx7kwJNXodrRt/O8ev0q32jXkniT+Gp2cQtr4=";
+
+  subPackages = [ "cmd/bkt" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/avivsinai/bitbucket-cli/internal/build.versionFromLdflags=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/bkt";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Bitbucket Cloud and Bitbucket Data Center, installing the `bkt` binary";
+    longDescription = ''
+      A gh-style command-line interface for Bitbucket Cloud and Bitbucket
+      Data Center: repositories, pull requests, branches, pipelines and more.
+      Unrelated to the `bkt` subprocess-caching tool and to swisscom's
+      bitbucket-cli.
+    '';
+    homepage = "https://github.com/avivsinai/bitbucket-cli";
+    changelog = "https://github.com/avivsinai/bitbucket-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "bkt";
+    maintainers = with lib.maintainers; [ avivsinai ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
