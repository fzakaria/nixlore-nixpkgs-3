From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:07:57 +0000
Message-ID: <603133.patch.0117a97c74c8@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/0117a97c74c83e24990a44dbc5cf084ca4ace9f8
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100757.uxlPVlSZOhFmvdh0ga-XW2Rn5dNlIUjJtz6-WVPwbEQ@z>

Add pmd-lang package for AI agent programming
---
 pkgs/by-name/pm/pmd-lang/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pm/pmd-lang/package.nix

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
new file mode 100644
index 000000000000..2cc835620234
--- /dev/null
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gcc,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pmd-lang";
+  version = "1.0.28";
+
+  src = fetchFromGitHub {
+    owner = "PMD-Lang";
+    repo = "pmd";
+    rev = "v${version}";
+    hash = lib.fakeHash;
+  };
+
+  cargoHash = lib.fakeHash;
+
+  # Statically linked SQLite amalgamation (see build.rs).
+  PMD_STATIC_SQLITE = "1";
+  nativeBuildInputs = [ gcc ];
+
+  meta = {
+    description = "128-bit binary programming language designed for AI agents";
+    homepage = "https://pmdlang.com";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "pmd";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
