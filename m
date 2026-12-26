From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calyx: init at 0.7.1-unstable-2026-11-17
Date: Sat, 26 Dec 2026 17:57:58 +0000
Message-ID: <607712.patch.7556e56fe147@nixpkgs.nixlore.dev>
In-Reply-To: <607712@nixpkgs.nixlore.dev>
References: <607712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607712/commits/7556e56fe147348c94c17e843f13a43ffb45b6b4
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calyx/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ca/calyx/package.nix

diff --git a/pkgs/by-name/ca/calyx/package.nix b/pkgs/by-name/ca/calyx/package.nix
new file mode 100644
index 000000000000..4223a2025549
--- /dev/null
+++ b/pkgs/by-name/ca/calyx/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "calyx";
+  version = "0.7.1-unstable-2026-11-17";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "calyxir";
+    repo = "calyx";
+    rev = "e1bca4bf6779ccc98b5099f9a2284ca3b0bef637";
+    hash = "sha256-8CWc6bn9HQeE+FbYcaq/qM39yXk+HKaMhhJrHdMjDrw=";
+  };
+
+  cargoHash = "sha256-bzIcVMAwVuzCBjB/jzlkNIkp/Zegzzbl/Sl36vG0iJk=";
+
+  cargoBuildFlags = [
+    "--package=calyx"
+    "--package=yxi"
+    "--package=auxin"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  env.CALYX_PRIMITIVES_DIR = "${placeholder "out"}/share/calyx";
+
+  meta = {
+    description = "Compiler for generating hardware accelerators from the Calyx intermediate language";
+    homepage = "https://calyxir.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rcoeurjoly ];
+    mainProgram = "calyx";
+  };
+})
