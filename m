From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlbase: init at 0.8.1
Date: Wed, 16 Dec 2026 12:49:16 +0000
Message-ID: <603186.patch.dec10c8f63b7@nixpkgs.nixlore.dev>
In-Reply-To: <603186@nixpkgs.nixlore.dev>
References: <603186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603186/commits/dec10c8f63b747d37ab952b4f1f89dd90f2f185f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rvben/yamlbase

Assisted-by: nix-init
---
 pkgs/by-name/ya/yamlbase/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ya/yamlbase/package.nix

diff --git a/pkgs/by-name/ya/yamlbase/package.nix b/pkgs/by-name/ya/yamlbase/package.nix
new file mode 100644
index 000000000000..c49ad477daa3
--- /dev/null
+++ b/pkgs/by-name/ya/yamlbase/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  zlib,
+  postgresql,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yamlbase";
+  version = "0.8.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rvben";
+    repo = "yamlbase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ob7z6ICrzbd0qpBMym7aypS1Ei8kGK+1FVqCPogV0SA=";
+  };
+
+  cargoHash = "sha256-X2KVe+wpIFhAiRvaV0Aisr+XyFLQQ5Gyd0WrvGVkXtI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  nativeCheckInputs = [
+    # In a couple of tests runs `psql` as a child process and does network IO
+    postgresql
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight SQL server that serves YAML-defined tables over standard SQL protocols";
+    homepage = "https://github.com/rvben/yamlbase";
+    changelog = "https://github.com/rvben/yamlbase/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "yamlbase";
+  };
+})
