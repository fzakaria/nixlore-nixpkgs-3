From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] edgepad: init at 0.4.2
Date: Mon, 21 Dec 2026 21:35:00 +0000
Message-ID: <605724.patch.188760558df0@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/188760558df00dcc5ab660ce78cf2f96c3240d3a
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgepad/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ed/edgepad/package.nix

diff --git a/pkgs/by-name/ed/edgepad/package.nix b/pkgs/by-name/ed/edgepad/package.nix
new file mode 100644
index 000000000000..b4386b57555a
--- /dev/null
+++ b/pkgs/by-name/ed/edgepad/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "edgepad";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "assembledev";
+    repo = "edgepad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yuwYSA036/H4U3W7uEeVBnep2JzmvJcp+B2d+cHBh4U=";
+  };
+
+  cargoHash = "sha256-K365BIWI9I88vAF3+jQNfSVa2iK0+mAx4twimOCmk3E=";
+
+  postInstall = ''
+    install -Dm644 packaging/70-edgepad.rules "$out/lib/udev/rules.d/70-edgepad.rules"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Run commands with touchpad edge gestures";
+    homepage = "https://github.com/assembledev/edgepad";
+    changelog = "https://github.com/assembledev/edgepad/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ lib.maintainers.assembledev ];
+    platforms = lib.platforms.linux;
+    mainProgram = "edgepad";
+  };
+})
