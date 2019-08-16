From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustfmt: make sure to test rustfmt instead of rustc
Date: Fri, 16 Aug 2019 10:57:51 +0000
Message-ID: <66713.patch.dc374218c903@nixpkgs.nixlore.dev>
In-Reply-To: <66713@nixpkgs.nixlore.dev>
References: <66713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66713/commits/dc374218c9038eb98fe1ba048d89f0df319f53c5
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: symphorien <symphorien@users.noreply.github.com>
---
 pkgs/development/compilers/rust/rustfmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
index 62a6ccbbef17..e564cabd85ec 100644
--- a/pkgs/development/compilers/rust/rustfmt.nix
+++ b/pkgs/development/compilers/rust/rustfmt.nix
@@ -7,7 +7,7 @@ rustPlatform.buildRustPackage rec {
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
   cargoVendorDir = "vendor";
   preBuild = "pushd src/tools/rustfmt";
-  postBuild = "popd";
+  preInstall = "popd";
 
   buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
 
