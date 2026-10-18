From: "Kacper Uminski" <kacper@lysator.liu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-awk: init at 0-unstable-2026-10-17
Date: Sun, 18 Oct 2026 23:08:47 +0000
Message-ID: <575781.patch.0435e9cd33df@nixpkgs.nixlore.dev>
In-Reply-To: <575781@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781/commits/0435e9cd33df61b2b1d2c3b37d89f305e1b6518f
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-awk/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-awk/package.nix

diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
new file mode 100644
index 000000000000..f4c5d820df3a
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-awk/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-awk";
+  version = "0-unstable-2026-12-28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "awk";
+    rev = "924fe4c2037bb6283c2ae8be2bc567d5989623d0";
+    hash = "sha256-Usfy51UlPfWtpvx8os5vFEoQb7IJJ4U7uLGhPnd58M0=";
+  };
+
+  cargoHash = "sha256-VxQlU4HLnB+B3TJsAWZ/5IIM62c842231uIKvioc8Tc=";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=^(?!latest-commit.*)(.*)$"
+    ];
+  };
+
+  meta = {
+    description = "Rust implementation of awk";
+    homepage = "https://github.com/uutils/awk";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    mainProgram = "awk";
+    maintainers = with lib.maintainers; [ kacper-uminski ];
+  };
+})
