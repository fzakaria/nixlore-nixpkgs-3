From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iroh-doctor: init at 0.101.0
Date: Mon, 21 Dec 2026 11:24:35 +0000
Message-ID: <605453.patch.b1752fdd6323@nixpkgs.nixlore.dev>
In-Reply-To: <605453@nixpkgs.nixlore.dev>
References: <605453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605453/commits/b1752fdd6323384b4dd86e5537de859be58151ce
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iroh-doctor/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ir/iroh-doctor/package.nix

diff --git a/pkgs/by-name/ir/iroh-doctor/package.nix b/pkgs/by-name/ir/iroh-doctor/package.nix
new file mode 100644
index 000000000000..9d9c92ebbef1
--- /dev/null
+++ b/pkgs/by-name/ir/iroh-doctor/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iroh-doctor";
+  version = "0.101.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "n0-computer";
+    repo = "iroh-doctor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bLOptu5Gw9bf0PIZ+9VImdclQJfezyW9FYDba3NMoIo=";
+  };
+
+  cargoHash = "sha256-iP5QOjv6YZWuXZJm+h94kNFIi9K1OH40+KdXsajxbU4=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for testing iroh connectivity";
+    homepage = "https://github.com/n0-computer/iroh-doctor";
+    license = with lib.licenses; [
+      asl20 # OR
+      mit
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "iroh-doctor";
+  };
+})
