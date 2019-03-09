From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: Fixes build with rust 1.33
Date: Sat, 09 Mar 2019 22:49:33 +0000
Message-ID: <57175.patch.42e99eb9a1f0@nixpkgs.nixlore.dev>
In-Reply-To: <57175@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175/commits/42e99eb9a1f0dff76d126ad3c256924796915e17
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    |  2 +-
 .../firefox/fix-build-with-rust-1.33.patch    | 21 +++++++++++++++++++
 .../networking/browsers/firefox/packages.nix  | 10 +++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/browsers/firefox/fix-build-with-rust-1.33.patch

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 1219f3bb895e..2d8bfec078bb 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -11,7 +11,7 @@
 , hunspell, libevent, libstartup_notification, libvpx
 , icu, libpng, jemalloc, glib
 , autoconf213, which, gnused, cargo, rustc, llvmPackages
-, rust-cbindgen, nodejs
+, rust-cbindgen, nodejs, fetchpatch
 , debugBuild ? false
 
 ### optionals
diff --git a/pkgs/applications/networking/browsers/firefox/fix-build-with-rust-1.33.patch b/pkgs/applications/networking/browsers/firefox/fix-build-with-rust-1.33.patch
new file mode 100644
index 000000000000..9cc070126361
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox/fix-build-with-rust-1.33.patch
@@ -0,0 +1,21 @@
+--- a/servo/components/style/gecko/regen_atoms.py
++++ b/servo/components/style/gecko/regen_atoms.py
+@@ -171,6 +171,7 @@
+ '''[1:]
+ 
+ MACRO_TEMPLATE = '''
++/// Returns a static atom by passing the literal string it represents.
+ #[macro_export]
+ macro_rules! atom {{
+ {body}\
+--- a/servo/components/style/gecko_string_cache/namespace.rs
++++ b/servo/components/style/gecko_string_cache/namespace.rs
+@@ -11,6 +11,8 @@
+ use std::fmt;
+ use std::ops::Deref;
+ 
++/// In Gecko namespaces are just regular atoms, so this is a simple macro to
++/// forward one macro to the other.
+ #[macro_export]
+ macro_rules! ns {
+     () => {
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 15764e05d859..b7fd41d014fe 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -18,6 +18,16 @@ rec {
 
     patches = [
       ./no-buildconfig-ffx65.patch
+      (fetchpatch {
+        url = "https://hg.mozilla.org/mozilla-central/raw-rev/f63ebd7e9e28";
+        sha256 = "0xmms4f3qxp6wfr76bqp8ymk14ksf86mmiwm2ka540zwqzhrc24b";
+      })
+      (fetchpatch {
+        url = "https://hg.mozilla.org/mozilla-central/raw-rev/4f2e84dc490d";
+        sha256 = "18ba9riwplchii60664j2shydb19s2gyd3jldr1225bqj3wky521";
+      })
+      # Modified version of: https://hg.mozilla.org/mozilla-central/rev/1a1d8b9f1a3a 
+      ./fix-build-with-rust-1.33.patch
     ];
 
     extraNativeBuildInputs = [ python3 ];
