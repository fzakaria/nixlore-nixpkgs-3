From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: 1.29.3 -> 1.29.4
Date: Sat, 12 Dec 2026 19:03:02 +0000
Message-ID: <601479.patch.bf93fa58e002@nixpkgs.nixlore.dev>
In-Reply-To: <601479@nixpkgs.nixlore.dev>
References: <601479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601479/commits/bf93fa58e002ce34ca81100bf3f88e64b9c99890
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/2026/12/17/Rustup-1.29.4/
changelog: https://github.com/rust-lang/rustup/blob/1.29.4/CHANGELOG.md
diff: https://github.com/rust-lang/rustup/compare/1.29.3...1.29.4
---
 .../0001-dynamically-patchelf-binaries.patch  | 48 +++++++++++--------
 .../development/tools/rust/rustup/default.nix |  6 +--
 2 files changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index 8479176feca8..e93453c0f638 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -1,8 +1,8 @@
 diff --git a/src/dist/component/package.rs b/src/dist/component/package.rs
-index 28e22f8..952a3b6 100644
+index 3225569f3d..77c0f590a8 100644
 --- a/src/dist/component/package.rs
 +++ b/src/dist/component/package.rs
-@@ -116,6 +116,8 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
+@@ -116,6 +116,8 @@ pub fn install(
          let root = self.path.join(actual_name);
  
          let manifest = utils::read_file("package manifest", &root.join("manifest.in"))?;
@@ -11,15 +11,21 @@ index 28e22f8..952a3b6 100644
          let mut builder = target.add(name, tx);
  
          for l in manifest.lines() {
-@@ -132,6 +134,7 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
+@@ -128,10 +130,11 @@ pub fn install(
+             match part.kind {
+                 ComponentPartKind::File => {
+                     if self.copy {
+-                        builder.copy_file(path, &src_path)?
++                        builder.copy_file(path.clone(), &src_path)?
                      } else {
-                         builder.move_file(path.clone(), &src_path)?
+-                        builder.move_file(path, &src_path)?
++                        builder.move_file(path.clone(), &src_path)?
                      }
-+                    nix_patchelf_if_needed(&prefix, &prefix.join(path.clone()))
++                    nix_patchelf_if_needed(&prefix, &prefix.join(path))
                  }
                  ComponentPartKind::Dir => {
                      if self.copy {
-@@ -154,6 +157,258 @@ impl<P: Deref<Target = Path>> DirectoryPackage<P> {
+@@ -154,6 +157,258 @@ pub(crate) fn components(&self) -> Vec<String> {
      }
  }
  
@@ -278,11 +284,24 @@ index 28e22f8..952a3b6 100644
  /// Handle the async result of io operations
  /// Replaces op.result with Ok(())
  fn filter_result(op: &mut CompletedIo) -> io::Result<()> {
+diff --git a/src/toolchain/distributable.rs b/src/toolchain/distributable.rs
+index aa06931ff6..c10a5645aa 100644
+--- a/src/toolchain/distributable.rs
++++ b/src/toolchain/distributable.rs
+@@ -205,6 +205,8 @@ pub fn create_fallback_command<T: AsRef<OsStr>>(
+         let binary = binary.as_ref();
+         assert!(binary == "cargo" || binary == "cargo.exe");
+ 
++        crate::dist::component::nix_update_links(self.toolchain.path(), false)?;
++
+         let src_file = self
+             .toolchain
+             .path()
 diff --git a/src/toolchain.rs b/src/toolchain.rs
-index 57ed54a..5c45a7a 100644
+index 57ed54a6c6..5c45a7a10f 100644
 --- a/src/toolchain.rs
 +++ b/src/toolchain.rs
-@@ -434,6 +434,10 @@ impl<'a> Toolchain<'a> {
+@@ -434,6 +434,10 @@ fn maybe_do_rust_analyzer_fallback(&self, binary: &str) -> anyhow::Result<Option
  
      #[cfg_attr(feature="otel", tracing::instrument(err, fields(binary, recursion = self.cfg.process.var("RUST_RECURSION_COUNT").ok())))]
      fn create_command<T: AsRef<OsStr> + Debug>(&self, binary: T) -> Result<Command, anyhow::Error> {
@@ -293,16 +312,3 @@ index 57ed54a..5c45a7a 100644
          // Create the path to this binary within the current toolchain sysroot
          let binary = if let Some(binary_str) = binary.as_ref().to_str() {
              if binary_str.to_lowercase().ends_with(EXE_SUFFIX) {
-diff --git a/src/toolchain/distributable.rs b/src/toolchain/distributable.rs
-index aa06931..c10a564 100644
---- a/src/toolchain/distributable.rs
-+++ b/src/toolchain/distributable.rs
-@@ -205,6 +205,8 @@ impl<'a> DistributableToolchain<'a> {
-         let binary = binary.as_ref();
-         assert!(binary == "cargo" || binary == "cargo.exe");
- 
-+        crate::dist::component::nix_update_links(self.toolchain.path(), false)?;
-+
-         let src_file = self
-             .toolchain
-             .path()
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 5a58fb934262..9597b5b32f9d 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -24,16 +24,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup";
-  version = "1.29.3";
+  version = "1.29.4";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rustup";
     tag = finalAttrs.version;
-    hash = "sha256-KEfqZtjUSVg0aJTgf5jC7jNJOPYIRuf+8uZRtOXQQ9o=";
+    hash = "sha256-/lsDNPPSFzN94L5Ab2QlwjdpkNqlHt1++uoyId25qaM=";
   };
 
-  cargoHash = "sha256-7NvkXWG8sa7zDveU1jWJ5C+KMpoSg/zSoP44UXNyjUw=";
+  cargoHash = "sha256-pd3uKUuQP5qclS+ozwrFcp2kXLM+w3wWJxynKknsbuQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
