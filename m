From: "Simon Sapin" <simon.sapin@exyr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Tue, 23 Jul 2019 14:27:54 +0000
Message-ID: <65303.patch.a15b8ce52fe1@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303/commits/a15b8ce52fe1c5898f46d33dfff6ca6bcd05f276
X-GitHub-Login: SimonSapin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cbindgen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cbindgen/default.nix b/pkgs/development/tools/rust/cbindgen/default.nix
index ca4b6825a38f..2bcaaebd2bd5 100644
--- a/pkgs/development/tools/rust/cbindgen/default.nix
+++ b/pkgs/development/tools/rust/cbindgen/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
 
   # https://github.com/eqrion/cbindgen/issues/338
-  RUSTC_BOOTSTRAP = 1;
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "A project for generating C bindings from Rust code";
