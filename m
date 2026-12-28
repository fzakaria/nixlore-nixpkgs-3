From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0.1.0-unstable-2026-12-03 -> 0.1.0-unstable-2026-12-27
Date: Mon, 28 Dec 2026 11:57:46 +0000
Message-ID: <608439.patch.79de913440e1@nixpkgs.nixlore.dev>
In-Reply-To: <608439@nixpkgs.nixlore.dev>
References: <608439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608439/commits/79de913440e1c785ce95e340948039c00c7df810
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/mattjgalloway/cgtcalc/compare/67799a9b666d4050d47a0e3338578579c5c465c1...a350bffc54124e36655a0aa1d3770317a44d24fe

Patch a test (added in https://github.com/mattjgalloway/cgtcalc/commit/b85f42fed0225e9ad2d7666d9186f7b3aefa4d75) that hardcoded `/bin/sleep`.
That failure had tripped up r-ryantm: https://nixpkgs-update-logs.nixos.org/cgtcalc/2026-12-22.log

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/by-name/cg/cgtcalc/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index beebb7d68e95..cac3f7d8ff39 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgtcalc";
-  version = "0.1.0-unstable-2026-12-03";
+  version = "0.1.0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "mattjgalloway";
     repo = "cgtcalc";
-    rev = "67799a9b666d4050d47a0e3338578579c5c465c1";
-    hash = "sha256-uCCd3xFbeabNMZjglJDobNtvcVZ+BFczzPEuVhwLQps=";
+    rev = "a350bffc54124e36655a0aa1d3770317a44d24fe";
+    hash = "sha256-EF+xyf93Ywkc99pM067Imch6oLzd5ZR/kN+6MxNCaso=";
   };
   nativeBuildInputs = [
     swift
@@ -27,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FBoYVbVMdSZ2q89h7Mcn6vlPNScTJqzoSJKS6wgUGwY=";
   };
 
+  postPatch = ''
+    substituteInPlace Tests/cgtcalcTests/CLITests.swift \
+      --replace-fail '"/bin/sleep"' "\"$(type -P sleep)\""
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
