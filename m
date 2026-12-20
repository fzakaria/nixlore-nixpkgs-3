From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsys35c: init at 1.14.0
Date: Sun, 20 Dec 2026 09:36:48 +0000
Message-ID: <605007.patch.6e5f12e76046@nixpkgs.nixlore.dev>
In-Reply-To: <605007@nixpkgs.nixlore.dev>
References: <605007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605007/commits/6e5f12e760466586f50b45a1553a21c971bf8121
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xs/xsys35c/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsys35c/package.nix

diff --git a/pkgs/by-name/xs/xsys35c/package.nix b/pkgs/by-name/xs/xsys35c/package.nix
new file mode 100644
index 000000000000..0fedc2122d21
--- /dev/null
+++ b/pkgs/by-name/xs/xsys35c/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  asciidoctor,
+  meson,
+  ninja,
+  pkg-config,
+  libpng,
+  zlib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsys35c";
+  version = "1.14.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kichikuou";
+    repo = "xsys35c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zOG/YO8Yq6u2AnKw2I3imFRlFv+3Hbo6WnUl6fjzfoU=";
+  };
+
+  nativeBuildInputs = [
+    asciidoctor
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libpng
+    zlib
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
+    description = "Compiler and decompiler for AliceSoft's System 3.x game engine";
+    homepage = "https://github.com/kichikuou/xsys35c";
+    changelog = "https://github.com/kichikuou/xsys35c/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "xsys35c";
+    platforms = lib.platforms.unix;
+  };
+})
