From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sys3c: init at 0.5.0
Date: Sun, 20 Dec 2026 09:38:52 +0000
Message-ID: <605008.patch.4931a2a69b8a@nixpkgs.nixlore.dev>
In-Reply-To: <605008@nixpkgs.nixlore.dev>
References: <605008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605008/commits/4931a2a69b8a67e6f366116aed3344d2af743bd3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sy/sys3c/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sy/sys3c/package.nix

diff --git a/pkgs/by-name/sy/sys3c/package.nix b/pkgs/by-name/sy/sys3c/package.nix
new file mode 100644
index 000000000000..4a75ca0bdea3
--- /dev/null
+++ b/pkgs/by-name/sy/sys3c/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  asciidoctor,
+  meson,
+  ninja,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sys3c";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kichikuou";
+    repo = "sys3c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-usW2TUMnu8G0gt8jppj6QwSYrQwxPVCswxmEdHsiH3c=";
+  };
+
+  nativeBuildInputs = [
+    asciidoctor
+    meson
+    ninja
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Compiler and decompiler for AliceSoft's System 1-3 game engines";
+    homepage = "https://github.com/kichikuou/sys3c";
+    changelog = "https://github.com/kichikuou/sys3c/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "sys3c";
+    platforms = lib.platforms.unix;
+  };
+})
