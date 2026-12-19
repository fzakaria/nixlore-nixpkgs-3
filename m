From: "Fernando Villalba" <nandovillalba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-trek: init at 0.1.0
Date: Sat, 19 Dec 2026 15:10:44 +0000
Message-ID: <604697.patch.a20ec7e05c08@nixpkgs.nixlore.dev>
In-Reply-To: <604697@nixpkgs.nixlore.dev>
References: <604697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604697/commits/a20ec7e05c08de72339a4d7cb703977ce1afc566
X-GitHub-Login: fernando-villalba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nix-trek/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-trek/package.nix

diff --git a/pkgs/by-name/ni/nix-trek/package.nix b/pkgs/by-name/ni/nix-trek/package.nix
new file mode 100644
index 000000000000..dd39591a5d51
--- /dev/null
+++ b/pkgs/by-name/ni/nix-trek/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  ps,
+  pkg-config,
+  sqlite,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-trek";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fernando-villalba";
+    repo = "nix-trek";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7HePEP3oLN9OxyNc04p2lV3uE9kzqNsErWkjfooaItA=";
+  };
+
+  cargoHash = "sha256-Ngzx5AyIcfYadY5cVC5FyzyqC7z3NiFJ+E3jKTSFscE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  nativeCheckInputs = [
+    git
+    ps
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI and CLI showing what is in a Nix store, why it is there, and what changed";
+    homepage = "https://github.com/fernando-villalba/nix-trek";
+    changelog = "https://github.com/fernando-villalba/nix-trek/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fernando-villalba ];
+    mainProgram = "nix-trek";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
