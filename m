From: "Aviral Agarwal" <42838937+Avr8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-llvm-cov: skip issue520 test
Date: Sat, 26 Dec 2026 11:27:04 +0000
Message-ID: <607606.patch.1884442da1a1@nixpkgs.nixlore.dev>
In-Reply-To: <607606@nixpkgs.nixlore.dev>
References: <607606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607606/commits/1884442da1a100d65dcbc24e6affbcb9df779f9e
X-GitHub-Login: Avr8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index ab42a5e532f5..648aa2ac02ec 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -68,6 +68,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=trybuild"
     "--skip=ui_test"
     "--skip=dep_coverage"
+    # expects cargo's pre-1.100 build-dir layout
+    # https://github.com/NixOS/nixpkgs/issues/607195
+    "--skip=issue520"
   ];
 
   meta = {
