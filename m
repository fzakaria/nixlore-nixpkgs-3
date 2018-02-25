From: "Garrett Berg" <googberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix #36542 and help newbies to NixOS get setup with rust quicker
Date: Sun, 25 Feb 2018 22:30:05 +0000
Message-ID: <35587.patch.fd9907067bee@nixpkgs.nixlore.dev>
In-Reply-To: <35587@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587/commits/fd9907067bee43c5917b0c0229e28a8a0341b9ef
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add example for setting up nix-shell, improve rust docs
- Rust docs: add gcc rust dependencies and fix carnix commands
- Fix a typo with the carnix command.
---
 doc/languages-frameworks/rust.section.md | 42 +++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index f0498eac5b19..1b0c3bd5b99d 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -16,6 +16,9 @@ cargo
 into the `environment.systemPackages` or bring them into
 scope with `nix-shell -p rustc cargo`.
 
+> You may also want the following for building crates with C dependencies:
+> `binutils gcc gnumake`
+
 For daily builds (beta and nightly) use either rustup from
 nixpkgs or use the [Rust nightlies
 overlay](#using-the-rust-nightlies-overlay).
@@ -76,7 +79,7 @@ an example for a minimal `hello` crate:
      Compiling hello v0.1.0 (file:///tmp/hello)
       Finished dev [unoptimized + debuginfo] target(s) in 0.20 secs
     $ carnix -o hello.nix --src ./. Cargo.lock --standalone
-    $ nix-build hello.nix
+    $ nix-build hello.nix -A hello_0_1_0
 
 Now, the file produced by the call to `carnix`, called `hello.nix`, looks like:
 
@@ -261,6 +264,43 @@ general. A number of other parameters can be overridden:
   };
   ```
 
+### Setting Up `nix-shell`
+Oftentimes you want to develop code using `nix-shell`. Using the example above,
+we want to do the following:
+
+- Have access to `cargo` and `rustc`
+- Have the `openssl` library available to the rust crate through
+  it's _normal_ compilation mechanism (`pkg-config`).
+
+`default.nix`:
+```
+with import <nixpkgs> {};
+((import ./hello.nix).hello {}).override {
+  crateOverrides = defaultCrateOverrides // {
+    hello = attrs: {
+        buildInputs = [
+        # Some example external dependencies
+        openssl xorg.libX11 xorg.libXtst
+        # For `nix-shell`
+        rustc cargo openssl pkgconfig
+      ];
+
+      # Set Relevant ENV Variables
+      RUST_BACKTRACE=1;
+    };
+  };
+}
+```
+
+You should now be able to run the following:
+```
+$ nix-shell --pure
+$ cargo build
+$ cargo test
+```
+
+Crates that have the above dependencies will still compile.
+
 ### Features
 
 One can also supply features switches. For example, if we want to
