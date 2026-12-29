From: "Martin Trojer" <martin.trojer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdroots: init at 0.4.4
Date: Tue, 29 Dec 2026 10:05:29 +0000
Message-ID: <608867.patch.0871b629551b@nixpkgs.nixlore.dev>
In-Reply-To: <608867@nixpkgs.nixlore.dev>
References: <608867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608867/commits/0871b629551b83cac761acd3ca2d47a425591c4b
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdroots/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/md/mdroots/package.nix

diff --git a/pkgs/by-name/md/mdroots/package.nix b/pkgs/by-name/md/mdroots/package.nix
new file mode 100644
index 000000000000..372a3f30701e
--- /dev/null
+++ b/pkgs/by-name/md/mdroots/package.nix
@@ -0,0 +1,61 @@
+{
+  # core
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  # buildInputs
+  sqlite,
+
+  # nativeCheckInputs
+  gitMinimal,
+
+  # nativeInstallCheckInputs
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdroots";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "martintrojer";
+    repo = "mdroots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KZNq8iDM4Ct7uoLD9hkNnTiTtu/yneFWimSdaTA4sqM=";
+  };
+
+  cargoHash = "sha256-0TcY4Ve4b2DIdsSQ71RK5fXGUGr1ZJi8skg7jRNb3RY=";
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
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Markdown and org language server and CLI with zero-config root discovery";
+    homepage = "https://github.com/martintrojer/mdroots";
+    changelog = "https://github.com/martintrojer/mdroots/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ martintrojer ];
+    mainProgram = "mdroots";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
