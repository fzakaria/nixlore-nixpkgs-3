From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3dec: init at 3.0.0
Date: Thu, 24 Dec 2026 10:41:25 +0000
Message-ID: <606849.patch.9feaa3a7cb76@nixpkgs.nixlore.dev>
In-Reply-To: <606849@nixpkgs.nixlore.dev>
References: <606849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606849/commits/9feaa3a7cb761a996313a8a236b15e18293a8782
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ps/ps3dec/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps3dec/package.nix

diff --git a/pkgs/by-name/ps/ps3dec/package.nix b/pkgs/by-name/ps/ps3dec/package.nix
new file mode 100644
index 000000000000..7bc5a5849fe1
--- /dev/null
+++ b/pkgs/by-name/ps/ps3dec/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ps3dec";
+  version = "3.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Redrrx";
+    repo = "ps3dec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MiHLGkQRn/J8l2KTP/kRLREqOJhS+vUfZhWczMs6hmQ=";
+  };
+
+  cargoHash = "sha256-vvN1qnnkC1Aen5kTU5+UW2p9vkmLg8ST9Gfe+v8rWWo=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Decrypter for PlayStation 3 disc images";
+    homepage = "https://github.com/Redrrx/ps3dec";
+    changelog = "https://github.com/Redrrx/ps3dec/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "ps3dec";
+  };
+})
