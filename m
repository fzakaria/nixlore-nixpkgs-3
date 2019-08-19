From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfmt: fix build on aarch64
Date: Mon, 19 Aug 2019 13:25:12 +0000
Message-ID: <66919.patch.06734a93e998@nixpkgs.nixlore.dev>
In-Reply-To: <66919@nixpkgs.nixlore.dev>
References: <66919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66919/commits/06734a93e998bdc80676e2f5f43661f42c474be1
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustfmt.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
index d7bcb994313f..537bdaf445cd 100644
--- a/pkgs/development/compilers/rust/rustfmt.nix
+++ b/pkgs/development/compilers/rust/rustfmt.nix
@@ -9,6 +9,9 @@ rustPlatform.buildRustPackage rec {
   preBuild = "pushd src/tools/rustfmt";
   preInstall = "popd";
 
+  # changes hash of vendor directory otherwise
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
   buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
 
   # As of 1.0.0 and rustc 1.30 rustfmt requires a nightly compiler
