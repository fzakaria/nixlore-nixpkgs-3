From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyst: init at 0.2.2
Date: Thu, 24 Dec 2026 00:51:25 +0000
Message-ID: <606721.patch.8dd467e11a00@nixpkgs.nixlore.dev>
In-Reply-To: <606721@nixpkgs.nixlore.dev>
References: <606721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606721/commits/8dd467e11a009ad06a0aeaf29cd0a3a781b22e9a
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyst/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyst/package.nix

diff --git a/pkgs/by-name/cy/cyst/package.nix b/pkgs/by-name/cy/cyst/package.nix
new file mode 100644
index 000000000000..c8e644e9dce6
--- /dev/null
+++ b/pkgs/by-name/cy/cyst/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cyst";
+  version = "0.2.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SquirrelJetpack";
+    repo = "cyst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FPIcmjeIz6qDjLofVCjeFAD63WUhVr4mySP0D4JxriM=";
+  };
+
+  cargoHash = "sha256-hbYdYPJZgeWH7+v2WL/T6mwjI88UEP+J8r4spxdrq9g=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Squirreljetpack/cyst";
+    description = "systemd TUI and CLI";
+    license = lib.licenses.agpl3Only;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ poz ];
+    mainProgram = "cyst";
+  };
+})
