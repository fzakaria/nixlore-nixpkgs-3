From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Sun, 28 Jun 2020 22:20:00 +0000
Message-ID: <77310.c650829791@nixpkgs.nixlore.dev>
In-Reply-To: <77310@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#issuecomment-650829791
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not see this before creating https://github.com/matthiaskrgr/cargo-cache/issues/84
The good (for me :D) news is that the tests I mentioned in said issue _do_ still fail.

The diff I tested
``` diff
diff --git a/pkgs/development/tools/rust/cargo-cache/default.nix b/pkgs/development/tools/rust/cargo-cache/default.nix
index 8dee10fe2f3..5215f971cbe 100644
--- a/pkgs/development/tools/rust/cargo-cache/default.nix
+++ b/pkgs/development/tools/rust/cargo-cache/default.nix
@@ -7,26 +7,22 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "matthiaskrgr";
     repo = pname;
-    # TODO: use v${version} when a tag is available
-    rev = "f3d113cc74644c4581c127e16b03e319677d669f";
-    sha256 = "1bc9c1r964w0766k3yhf79d30ldv37vyiji8wnqspk5sl2gzn0iq";
+    rev = "v${version}";
+    sha256 = "0xhm7jlqq9nl1r8plx51x7aisza665f28d9h649b62904mx2ad7k";
   };
 
-  cargoSha256 = "1wzl8xvn3i5qgc4zmdqdh4kd8ww2ll2g14w4rf31i9lvq1ipa031";
+  cargoSha256 = "09vsalxh07bk1d48iyl0ncyzsscxlnf0dn96a2vbb1lin2qa2axm";
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
   checkPhase = ''
-    cargo test -- \
-      --skip CargoCachePaths \
-      --skip alternative_registry_works \
-      --skip cargo_new_and_run_local
+    cargo test --features offline_tests
   '';
 
   meta = with lib; {
-    description = "Manage cargo cache";
+    description = "manage cargo cache (\${CARGO_HOME}, ~/.cargo/), print sizes of dirs and remove dirs selectively";
     homepage = "https://github.com/matthiaskrgr/cargo-cache";
-    license = with licenses; [ asl20 mit ];
+    license = with licenses; [ asl20 /* or */ mit ];
     maintainers = with maintainers; [ filalex77 ];
   };
 }
```
The still-failing tests
```
cargo-cache> failures:
cargo-cache> ---- library::libtests::test_CargoCachePaths_paths stdout ----
cargo-cache> thread 'library::libtests::test_CargoCachePaths_paths' panicked at 'assertion failed: `(left == right)`
cargo-cache> left: `["source", "target", "cargo_home_cargo_cache_paths"]`,
cargo-cache> right: `["cargo-cache", "target", "cargo_home_cargo_cache_paths"]`', src/test_helpers.rs:51:5
cargo-cache> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
cargo-cache> ---- library::libtests::test_CargoCachePaths_print stdout ----
cargo-cache> thread 'library::libtests::test_CargoCachePaths_print' panicked at 'assertion failed: `(left == right)`
cargo-cache> left: `["source", "target", "cargo_home_cargo_cache_paths_print"]`,
cargo-cache> right: `["cargo-cache", "target", "cargo_home_cargo_cache_paths_print"]`', src/test_helpers.rs:51:5
cargo-cache> failures:
cargo-cache> library::libtests::test_CargoCachePaths_paths
cargo-cache> library::libtests::test_CargoCachePaths_print
cargo-cache> test result: FAILED. 80 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out
cargo-cache> error: test failed, to rerun pass '--bin cargo-cache'
builder for '/nix/store/c5ifzay45wcr0pqzx2pqmjksq3p0l68y-cargo-cache-0.4.3.drv' failed with exit code 101; last 10 log lines:
   right: `["cargo-cache", "target", "cargo_home_cargo_cache_paths_print"]`', src/test_helpers.rs:51:5
  
  
  failures:
      library::libtests::test_CargoCachePaths_paths
      library::libtests::test_CargoCachePaths_print
  
  test result: FAILED. 80 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out
```
