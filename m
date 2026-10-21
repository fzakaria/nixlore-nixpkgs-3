From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mayberry: init at 0.8.32
Date: Wed, 21 Oct 2026 21:52:38 +0000
Message-ID: <577043.patch.79c35a430d7c@nixpkgs.nixlore.dev>
In-Reply-To: <577043@nixpkgs.nixlore.dev>
References: <577043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577043/commits/79c35a430d7c055a8c3523d8980e4997e684fe77
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021215238._dnqs-bJ8kcI5ia3Y-qh9tRLIiFAPf8FC70Nnul9s90@z>

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ma/mayberry/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ma/mayberry/package.nix

diff --git a/pkgs/by-name/ma/mayberry/package.nix b/pkgs/by-name/ma/mayberry/package.nix
new file mode 100644
index 000000000000..d4348b5bf0bb
--- /dev/null
+++ b/pkgs/by-name/ma/mayberry/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mayberry";
+  version = "0.8.32";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "SoFriendly";
+    repo = "mayberry-branch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vCtoAWnMcEYvLFSSRRbrtCyUn60iMMzUyNqq9Ns47yM=";
+  };
+
+  vendorHash = "sha256-oe5njWVW7EEvxTY+HlNGqXr4ZYQ8KZDP4H3dzItUE3s=";
+
+  subPackages = [ "cmd/branch" ];
+
+  # tests spin up httptest servers
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/branch $out/bin/mayberry
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Federated library branch daemon for Mayberry";
+    homepage = "https://joinmayberry.com/";
+    changelog = "https://github.com/SoFriendly/mayberry-branch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    mainProgram = "mayberry";
+  };
+})
