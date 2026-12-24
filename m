From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] cargo-binstall: 1.30.0 -> 1.31.0
Date: Thu, 24 Dec 2026 09:41:38 +0000
Message-ID: <606832.patch.5e344388c339@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/5e344388c339cea4a85381afa41064c99afb7131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094138.CzAXEUqmgPaNKMwGc9tKDoBZutWUM88KfKBBJv0nRs8@z>

Diff: https://github.com/cargo-bins/cargo-binstall/compare/v1.30.0...v1.31.0

Changelog: https://github.com/cargo-bins/cargo-binstall/releases/tag/v1.31.0
(cherry picked from commit 231b5644a65a9b8fa1cbe08f8a580a411e0bb6e6)
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index a35129748b36..cf06493d2569 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -14,16 +14,16 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "cargo-bins";
     repo = "cargo-binstall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDBnXlW5NgxpNg722TVrhDTZ0pgsTpnZ/3QonKpLQSk=";
+    hash = "sha256-z6oQxoJLFYG1j2LaMn1CPRZhawDncBSl1ZxuF4JJzLA=";
   };
 
-  cargoHash = "sha256-S5WCLQwHlTCXEFE+tCgbibLgb6IyjrHzQa24eFWmO34=";
+  cargoHash = "sha256-4gu5Svf2fLLtmGTIpLNcGCX+i0GJhymF5+LSf8SeGsQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -56,6 +56,11 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     "cargo-binstall"
   ];
 
+  # The tests need a system root certificate to be set
+  preCheck = ''
+    export SSL_CERT_FILE="$PWD/crates/bin/tests/root-certificates/isrg-root-x2.pem"
+  '';
+
   checkFlags = [
     # requires internet access
     "--skip=download::test::test_and_extract"
