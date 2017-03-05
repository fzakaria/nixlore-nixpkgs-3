From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] doc: document buildRustPackage
Date: Sun, 05 Mar 2017 09:11:03 +0000
Message-ID: <23510.patch.c2a5a0ebba4a@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/c2a5a0ebba4a616cbd8e6ea324edddad61e7ec7e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 48 ++++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index faf750437d1b..6ed2872666e2 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -6,11 +6,7 @@ date: 2017-03-05
 
 # User's Guide to the Rust Infrastructure
 
-Rust is packaged with nixpkgs, although there are no rust crates packaged in
-nixpkgs.
-Therefor, one has to use `cargo` directly.
-
-To install the rust compiler and cargo, one has to put
+To install the rust compiler and cargo put
 
 ```
 rustStable.rustc
@@ -20,14 +16,44 @@ rustStable.cargo
 into the `environment.systemPackages` or bring them into scope with
 `nix-shell -p rustStable.rustc -p rustStable.cargo`.
 
-There are also `rustUnstable` and `rustNightly` package sets available,
-though, as nixpkgs does not update the nightlies very often, one should rather
-use an alternative approach for installing the nightly version of rust.
+There are also `rustBeta` and `rustNightly` package sets available.
+These are not updated very regulary. For daily builds see [Using the Rust nightlies overlay](#using-the-rust-nightlies-overlay)
+
+## Packaging Rust applications
+
+Rust applications are packaged by using the `buildRustPackage` helper from `rustPlatform`:
+
+``` from
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "ripgrep-${version}";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "BurntSushi";
+    repo = "ripgrep";
+    rev = "${version}";
+    sha256 = "0y5d1n6hkw85jb3rblcxqas2fp82h3nghssa4xqrhqnz25l799pj";
+  };
+
+  depsSha256 = "0q68qyl2h6i0qsz82z840myxlnjay8p1w5z7hfyr8fqp7wgwa9cx";
+
+  meta = with stdenv.lib; {
+    description = "A utility that combines the usability of The Silver Searcher with the raw speed of grep";
+    homepage = https://github.com/BurntSushi/ripgrep;
+    license = with licenses; [ unlicense ];
+    maintainers = [ maintainers.tailhook ];
+    platforms = platforms.all;
+  };
+}
+```
+
+`buildRustPackage` requires a `depsSha256` attribute which is computed over all crate sources of this package. Currently it is obtained by inserting a fake checksum into the expression and building the package once. The correct checksum can be then take from the failed build.
 
-There is, however [nixcrates](https://github.com/fractalide/nixcrates)
-which might be used to install crates with nix.
+To install creates with nix there is also an experimental project called [nixcrates](https://github.com/fractalide/nixcrates).
 
-## Using Rust nightlies (with an overlay)
+## Using the Rust nightlies overlay
 
 Mozilla provides an overlay for nixpkgs which can be used to bring a nightly
 version of Rust into scope.
