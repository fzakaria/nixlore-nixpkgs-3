From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:08:03 +0000
Message-ID: <603133.patch.73239e6ad7b2@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/73239e6ad7b26bb10c92c563893bed763d5ba893
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add checkFlags to skip specific tests for PMD.
---
 pkgs/by-name/pm/pmd-lang/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
index 91f62de0a26d..90e9cc7dc7fa 100644
--- a/pkgs/by-name/pm/pmd-lang/package.nix
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -24,6 +24,11 @@ rustPlatform.buildRustPackage rec {
   PMD_STATIC_SQLITE = "1";
   nativeBuildInputs = [ gcc ];
 
+  # This test runs a native binary that is not available in the sandbox.
+  checkFlags = [
+    "--skip=language_phase7_interpreter_and_native"
+  ];
+
   meta = {
     description = "128-bit binary programming language designed for AI agents";
     homepage = "https://pmdlang.com";
