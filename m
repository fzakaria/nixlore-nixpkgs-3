From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable Rust doctests on Darwin.
Date: Tue, 06 Nov 2018 18:42:27 +0000
Message-ID: <49839.patch.9ba57f95917a@nixpkgs.nixlore.dev>
In-Reply-To: <49839@nixpkgs.nixlore.dev>
References: <49839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49839/commits/9ba57f95917aa07cdda2df427a7e4693598daa29
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Rust 1.30 (?) some Rust crates do not build, see e.g. #49693 and #49708
and fail with:

dyld: Symbol not found: __ZTIN4llvm2cl18GenericOptionValueE

So far, the common pattern seems to be that the linking fails in doctests. This
change is a temporary workaround that disables doctests for Rust crates on
Darwin. This avoids the need to patch individual derivations and still runs
library tests.
---
 pkgs/build-support/rust/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 5fdcf520440e..e6f5d9275f74 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -80,10 +80,14 @@ in stdenv.mkDerivation (args // {
     runHook postBuild
   '';
 
-  checkPhase = args.checkPhase or ''
+  checkPhase = let
+    # Temporary work around for failing doc tests on Darwin:
+    # https://github.com/NixOS/nixpkgs/issues/49693#issuecomment-435617384
+    cargoTest = if stdenv.isDarwin then "cargo test --lib" else "cargo test";
+  in args.checkPhase or ''
     runHook preCheck
     echo "Running cargo test"
-    cargo test
+    ${cargoTest}
     runHook postCheck
   '';
 
