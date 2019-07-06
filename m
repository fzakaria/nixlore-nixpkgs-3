From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: build-rust-crate: fix for binary crate building.
Date: Sat, 06 Jul 2019 15:47:44 +0000
Message-ID: <64385.patch.590ce87c6f92@nixpkgs.nixlore.dev>
In-Reply-To: <64385@nixpkgs.nixlore.dev>
References: <64385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64385/commits/590ce87c6f9241f8700c1be2ad60c51d8ab32540
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #64313.

build-rust-crate used to always build a crate that had a source file
with the same name as the crate as a library crate. This would break in
the cases of the crate being a binary crate containing a source file
with the same name, e.g. in xargo.

Cargo used to erroneously allow a crate with the following contents in it's cargo
toml:
```toml
[lib]
name = "foo"
```
having its main source file named `src/foo.rs`. This is behaviour that
cargo warns about.

This pull request is marked as WIP because the version of way-cooler
that is in nixpkgs depends on an old version of the crate `c_vec` that
assumed the erroneous behaviour of cargo. Unfortunately this pull
request will make the build of way-cooler fail until the dependency is
updated to a new version.
---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix  | 2 --
 pkgs/build-support/rust/build-rust-crate/test/default.nix | 1 -
 2 files changed, 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 2999c3d4c1d9..9332dd28bf98 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -85,8 +85,6 @@
        build_lib ${libPath}
     elif [[ -e src/lib.rs ]]; then
        build_lib src/lib.rs
-    elif [[ -e src/${libName}.rs ]]; then
-       build_lib src/${libName}.rs
     fi
 
     echo "$EXTRA_LINK_SEARCH" | while read i; do
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index f3f9ef377c8c..bc9ab9818704 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -58,7 +58,6 @@ let
     cases = {
       libPath =  { libPath = "src/my_lib.rs"; src = mkLib "src/my_lib.rs"; };
       srcLib =  { src = mkLib "src/lib.rs"; };
-      customLibName =  { libName = "test_lib"; src = mkLib "src/test_lib.rs"; };
       customLibNameAndLibPath =  { libName = "test_lib"; libPath = "src/best-lib.rs"; src = mkLib "src/best-lib.rs"; };
       crateBinWithPath =  { crateBin = [{ name = "test_binary1"; path = "src/foobar.rs"; }]; src = mkBin "src/foobar.rs"; };
       crateBinNoPath1 =  { crateBin = [{ name = "my-binary2"; }]; src = mkBin "src/my_binary2.rs"; };
