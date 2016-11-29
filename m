From: "joachim schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 01:10:05 +0000
Message-ID: <20780.patch.c73a9d69763b@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780/commits/c73a9d69763b4feda0a2a4d7b94d949abfcb2728
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/beta.nix      | 16 +++++-----
 pkgs/development/compilers/rust/default.nix   |  2 +-
 pkgs/development/compilers/rust/head.nix      | 29 -------------------
 pkgs/development/compilers/rust/nightly.nix   | 29 +++++++++++++++++++
 .../development/compilers/rust/nightlyBin.nix |  6 ----
 .../patches/disable-lockfile-check-beta.patch | 25 ++++++++++++++++
 .../disable-lockfile-check-nightly.patch      | 25 ++++++++++++++++
 .../disable-lockfile-check-stable.patch       | 25 ++++++++++++++++
 .../rust/patches/disable-lockfile-check.patch | 25 ----------------
 pkgs/development/compilers/rust/rustc.nix     |  6 ++--
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  6 ++--
 12 files changed, 120 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/head.nix
 create mode 100644 pkgs/development/compilers/rust/nightly.nix
 create mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-beta.patch
 create mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
 create mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
 delete mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check.patch

diff --git a/pkgs/development/compilers/rust/beta.nix b/pkgs/development/compilers/rust/beta.nix
index db19391575f9..a4e55f970eba 100644
--- a/pkgs/development/compilers/rust/beta.nix
+++ b/pkgs/development/compilers/rust/beta.nix
@@ -3,13 +3,13 @@
 
 rec {
   rustc = callPackage ./rustc.nix {
-    shortVersion = "beta-2016-08-17";
+    shortVersion = "beta-2016-11-16";
     forceBundledLLVM = false;
     configureFlags = [ "--release-channel=beta" ];
-    srcRev = "822166b842e4d0b32fafc8b077fb927ec281253d";
-    srcSha = "1zkv7hyjvcj7kvbngf309skgllk6rd7727a6hkvhd3hg8jlz0d00";
+    srcRev = "e627a2e6edbc7b7fd205de8ca7c86cff76655f4d";
+    srcSha = "14sbhn6dp6rri1rpkspjlmy359zicwmyppdak52xj1kqhcjn71wa";
     patches = [
-      ./patches/disable-lockfile-check.patch
+      ./patches/disable-lockfile-check-beta.patch
     ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
     inherit targets;
     inherit targetPatches;
@@ -18,10 +18,10 @@ rec {
   };
 
   cargo = callPackage ./cargo.nix rec {
-    version = "beta-2016-07-25";
-    srcRev = "f09ef68cc47956ccc5f99212bdcdd15298c400a0";
-    srcSha = "1r6q9jd0fl6mzhwkvrrcv358q2784hg51dfpy28xgh4n61m7c155";
-    depsSha256 = "1p1ygabg9k9b0azm0mrx8asjzdi35c5zw53iysba198lli6bhdl4";
+    version = "0.14.0";
+    srcRev = "eca9e159b6b0d484788ac757cf23052eba75af55";
+    srcSha = "1zm5rzw1mvixnkzr4775pcxx6k235qqxbysyp179cbxsw3dm045s";
+    depsSha256 = "0gpn0cpwgpzwhc359qn6qplx371ag9pqbwayhqrsydk1zm5bm3zr";
 
     inherit rustc; # the rustc that will be wrapped by cargo
     inherit rustPlatform; # used to build cargo
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index dd2d47e940d1..c090cc07d01f 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -15,7 +15,7 @@ rec {
     srcSha = "1w0alyyc29cy2lczrqvg1kfycjxy0xg8fpzdac80m88fxpv23glp";
 
     patches = [
-      ./patches/disable-lockfile-check.patch
+      ./patches/disable-lockfile-check-stable.patch
     ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
 
     inherit targets;
diff --git a/pkgs/development/compilers/rust/head.nix b/pkgs/development/compilers/rust/head.nix
deleted file mode 100644
index 2288a360a518..000000000000
--- a/pkgs/development/compilers/rust/head.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, callPackage, rustPlatform,
-  targets ? [], targetToolchains ? [], targetPatches ? [] }:
-
-rec {
-  rustc = callPackage ./rustc.nix {
-    shortVersion = "master-1.13.0";
-    forceBundledLLVM = false;
-    configureFlags = [ "--release-channel=nightly" ];
-    srcRev = "308824acecf902f2b6a9c1538bde0324804ba68e";
-    srcSha = "17zv1a27a7w6n3a22brriqx5m6i4s3nsj7mlnpliwghlbz8q7384";
-    patches = [
-      ./patches/disable-lockfile-check.patch
-    ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
-    inherit targets;
-    inherit targetPatches;
-    inherit targetToolchains;
-    inherit rustPlatform;
-  };
-
-  cargo = callPackage ./cargo.nix rec {
-    version = "master-2016-07-25";
-    srcRev = "f09ef68cc47956ccc5f99212bdcdd15298c400a0";
-    srcSha = "1r6q9jd0fl6mzhwkvrrcv358q2784hg51dfpy28xgh4n61m7c155";
-    depsSha256 = "1p1ygabg9k9b0azm0mrx8asjzdi35c5zw53iysba198lli6bhdl4";
-
-    inherit rustc; # the rustc that will be wrapped by cargo
-    inherit rustPlatform; # used to build cargo
-  };
-}
diff --git a/pkgs/development/compilers/rust/nightly.nix b/pkgs/development/compilers/rust/nightly.nix
new file mode 100644
index 000000000000..81741105e261
--- /dev/null
+++ b/pkgs/development/compilers/rust/nightly.nix
@@ -0,0 +1,29 @@
+{ stdenv, callPackage, rustPlatform,
+  targets ? [], targetToolchains ? [], targetPatches ? [] }:
+
+rec {
+  rustc = callPackage ./rustc.nix {
+    shortVersion = "nightly-2016-11-23";
+    forceBundledLLVM = false;
+    configureFlags = [ "--release-channel=nightly" ];
+    srcRev = "d5814b03e652043be607f96e24709e06c2b55429";
+    srcSha = "0x2vr1mda0mr8q28h96zfpv0f26dyrg8jwxznlh6gk0y0mprgcbr";
+    patches = [
+     ./patches/disable-lockfile-check-nightly.patch
+    ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
+    inherit targets;
+    inherit targetPatches;
+    inherit targetToolchains;
+    inherit rustPlatform;
+  };
+
+  cargo = callPackage ./cargo.nix rec {
+    version = "nightly-2016-07-25";
+    srcRev = "f09ef68cc47956ccc5f99212bdcdd15298c400a0";
+    srcSha = "1r6q9jd0fl6mzhwkvrrcv358q2784hg51dfpy28xgh4n61m7c155";
+    depsSha256 = "055ky0lkrcsi976kmvc4lqyv0sjdpcj3jv36kz9hkqq0gip3crjc";
+
+    inherit rustc; # the rustc that will be wrapped by cargo
+    inherit rustPlatform; # used to build cargo
+  };
+}
diff --git a/pkgs/development/compilers/rust/nightlyBin.nix b/pkgs/development/compilers/rust/nightlyBin.nix
index eff5db9143f1..47d918ddf3e6 100644
--- a/pkgs/development/compilers/rust/nightlyBin.nix
+++ b/pkgs/development/compilers/rust/nightlyBin.nix
@@ -48,12 +48,6 @@ rec {
           --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
           "$out/bin/rustc"
       ''}
-
-      # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
-      # (or similar) here. It causes strange effects where rustc loads
-      # the wrong libraries in a bootstrap-build causing failures that
-      # are very hard to track dow. For details, see
-      # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
     '';
   };
 }
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-beta.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-beta.patch
new file mode 100644
index 000000000000..a6fe3413fd21
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/disable-lockfile-check-beta.patch
@@ -0,0 +1,25 @@
+From 5702d7cdb2bed7ac3af3c01087b181da35f6e108 Mon Sep 17 00:00:00 2001
+From: joachim schiele <js@lastlog.de>
+Date: Thu, 24 Nov 2016 22:25:48 +0100
+Subject: [PATCH 2/2] asdf
+
+---
+ src/tools/tidy/src/main.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
+index cabaee5..685df94 100644
+--- a/src/tools/tidy/src/main.rs
++++ b/src/tools/tidy/src/main.rs
+@@ -48,7 +48,7 @@ fn main() {
+     errors::check(&path, &mut bad);
+     cargo::check(&path, &mut bad);
+     features::check(&path, &mut bad);
+-    cargo_lock::check(&path, &mut bad);
++    //cargo_lock::check(&path, &mut bad);
+     pal::check(&path, &mut bad);
+ 
+     if bad {
+-- 
+2.10.0
+
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
new file mode 100644
index 000000000000..c89d22dcb1ea
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
@@ -0,0 +1,25 @@
+From ac204f8be95cdb2350a1dd893641e38528aaf01d Mon Sep 17 00:00:00 2001
+From: joachim schiele <js@lastlog.de>
+Date: Fri, 25 Nov 2016 02:17:02 +0100
+Subject: [PATCH] asdf
+
+---
+ src/tools/tidy/src/main.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
+index cb11fe2..c9b7d2a 100644
+--- a/src/tools/tidy/src/main.rs
++++ b/src/tools/tidy/src/main.rs
+@@ -45,7 +45,7 @@ fn main() {
+     bins::check(&path, &mut bad);
+     style::check(&path, &mut bad);
+     errors::check(&path, &mut bad);
+-    cargo::check(&path, &mut bad);
++    //cargo::check(&path, &mut bad);
+     features::check(&path, &mut bad);
+     pal::check(&path, &mut bad);
+ 
+-- 
+2.10.0
+
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
new file mode 100644
index 000000000000..0c01cb1a7f19
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
@@ -0,0 +1,25 @@
+From e7378e267bba203bd593b49705c24303b0a46cb7 Mon Sep 17 00:00:00 2001
+From: David Craven <david@craven.ch>
+Date: Wed, 1 Jun 2016 01:41:35 +0200
+Subject: [PATCH] disable-lockfile-check
+
+---
+ src/tools/tidy/src/main.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
+index 2839bbd..50142ff 100644
+--- a/src/tools/tidy/src/main.rs
++++ b/src/tools/tidy/src/main.rs
+@@ -47,7 +47,7 @@ fn main() {
+     errors::check(&path, &mut bad);
+     cargo::check(&path, &mut bad);
+     features::check(&path, &mut bad);
+-    cargo_lock::check(&path, &mut bad);
++    //cargo_lock::check(&path, &mut bad);
+ 
+     if bad {
+         panic!("some tidy checks failed");
+-- 
+2.8.3
+
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check.patch
deleted file mode 100644
index 0c01cb1a7f19..000000000000
--- a/pkgs/development/compilers/rust/patches/disable-lockfile-check.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From e7378e267bba203bd593b49705c24303b0a46cb7 Mon Sep 17 00:00:00 2001
-From: David Craven <david@craven.ch>
-Date: Wed, 1 Jun 2016 01:41:35 +0200
-Subject: [PATCH] disable-lockfile-check
-
----
- src/tools/tidy/src/main.rs | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
-index 2839bbd..50142ff 100644
---- a/src/tools/tidy/src/main.rs
-+++ b/src/tools/tidy/src/main.rs
-@@ -47,7 +47,7 @@ fn main() {
-     errors::check(&path, &mut bad);
-     cargo::check(&path, &mut bad);
-     features::check(&path, &mut bad);
--    cargo_lock::check(&path, &mut bad);
-+    //cargo_lock::check(&path, &mut bad);
- 
-     if bad {
-         panic!("some tidy checks failed");
--- 
-2.8.3
-
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 04543f17ec98..92cd93e86a7d 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
 
   # We need rust to build rust. If we don't provide it, configure will try to download it.
   configureFlags = configureFlags
-                ++ [ "--enable-local-rust" "--local-rust-root=${rustPlatform.rust.rustc}" "--enable-rpath" ]
+                ++ [ "--enable-local-rust" "--local-rust-root=${rustPlatform.rust.rustc}" "--enable-rpath" "--release-channel=nightly"]
                 # ++ [ "--jemalloc-root=${jemalloc}/lib"
                 ++ [ "--default-linker=${stdenv.cc}/bin/cc" "--default-ar=${binutils.out}/bin/ar" ]
                 ++ optional (stdenv.cc.cc ? isClang) "--enable-clang"
@@ -97,11 +97,11 @@ stdenv.mkDerivation {
     rm -vr src/test/run-make/linker-output-non-utf8 || true
 
     # Remove test targeted at LLVM 3.9 - https://github.com/rust-lang/rust/issues/36835
-    rm -vr src/test/run-pass/issue-36023.rs || true
+    rm -fvr src/test/run-pass/issue-36023.rs
 
     # Disable test getting stuck on hydra - possible fix:
     # https://reviews.llvm.org/rL281650
-    rm -vr src/test/run-pass/issue-36474.rs || true
+    rm -fvr src/test/run-pass/issue-36474.rs
 
     # Useful debugging parameter
     # export VERBOSE=1
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b825c1132450..905ff02d000b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -91,6 +91,7 @@ doNotDisplayTwice rec {
   rekonqWrapper = rekonq; # added 2015-01
   rssglx = rss-glx; #added 2015-03-25
   rubygems = throw "deprecated 2016-03-02: rubygems is now bundled with ruby";
+  rustUnstable = rustNightly; # added 2016-11-29
   rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
   samsungUnifiedLinuxDriver = samsung-unified-linux-driver; # added 2016-01-25
   saneBackends = sane-backends; # added 2016-01-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 187e8de8e7c8..0f49c9e8e475 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5215,16 +5215,16 @@ in
   };
 
   rust = rustStable;
-  rustcNightlyBin = lowPrio(callPackage ../development/compilers/rust/nightlyBin.nix {});
-  rustcNightlyBin-2016-11-26 = rustcNightlyBin;
+  rustcNightlyBin = lowPrio (callPackage ../development/compilers/rust/nightlyBin.nix {});
   rustStable = callPackage ../development/compilers/rust {};
   rustBeta = callPackage ../development/compilers/rust/beta.nix {};
-  rustUnstable = callPackage ../development/compilers/rust/head.nix {
+  rustNightly = callPackage ../development/compilers/rust/nightly.nix {
     rustPlatform = recurseIntoAttrs (makeRustPlatform rustBeta);
   };
 
   cargo = rust.cargo;
   rustc = rust.rustc;
+
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
 
   makeRustPlatform = rust: lib.fix (self:
