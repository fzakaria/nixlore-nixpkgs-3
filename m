From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhit: init at 2.1.0
Date: Sat, 21 Nov 2026 11:26:38 +0000
Message-ID: <591246.patch.28884959eead@nixpkgs.nixlore.dev>
In-Reply-To: <591246@nixpkgs.nixlore.dev>
References: <591246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591246/commits/28884959eeadd7df7d6e33ae254ee1588f55b094
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhit/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhit/package.nix

diff --git a/pkgs/by-name/rh/rhit/package.nix b/pkgs/by-name/rh/rhit/package.nix
new file mode 100644
index 000000000000..07910063c080
--- /dev/null
+++ b/pkgs/by-name/rh/rhit/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rhit";
+  version = "2.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Canop";
+    repo = "rhit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MzhXCLOSOmwRkvL+ORYw1H/kJrMwEtzrp4fxB33xARI=";
+  };
+
+  cargoHash = "sha256-1Ac7S7JYMVta7sc9WVH7f7iHPI8FVm8UzhV98CgeEGk=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://dystroy.org/rhit/";
+    description = "Nginx log explorer";
+    changelog = "https://github.com/Canop/rhit/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "rhit";
+  };
+})
