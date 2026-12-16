From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildFHSEnv: keep gcc installation directories in one libdir
Date: Wed, 16 Dec 2026 17:08:46 +0000
Message-ID: <603278.patch.4f80a9cf1d3a@nixpkgs.nixlore.dev>
In-Reply-To: <603278@nixpkgs.nixlore.dev>
References: <603278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603278/commits/4f80a9cf1d3ac0fe06193fcdb0260fdba0efb8e3
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix   |  1 +
 .../rootfs-builder/src/main.rs                | 28 ++++++++++++++++---
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index 21316d47d5d2..3210f3581fa1 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -226,6 +226,7 @@ let
           paths32
           isMultiBuild
           includeClosures
+          defaultLib
           ;
         nativeBuildInputs = [ pkgs.jq ];
       }
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
index ab11ba807350..f7c9d7afc0b0 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
@@ -33,6 +33,7 @@ struct StructuredAttrsRoot {
     paths: Vec<InputDrv>,
     paths32: Vec<InputDrv>,
     include_closures: bool,
+    default_lib: String,
 }
 
 #[derive(Copy, Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
@@ -165,11 +166,24 @@ fn collect_candidate_paths(
     Ok(candidates)
 }
 
-fn remap_native_path(root: &Path, p: &Path) -> Option<PathBuf> {
+fn remap_gcc_path(p: &Path, libdir: &str) -> Option<PathBuf> {
+    let no_lib = p.strip_prefix("lib/").ok()?;
+    if !no_lib.starts_with("gcc/") {
+        return None;
+    }
+
+    Some(PathBuf::from("usr/").join(libdir).join(no_lib))
+}
+
+fn remap_native_path(root: &Path, p: &Path, default_lib: &str) -> Option<PathBuf> {
     if p.starts_with("bin/") || p.starts_with("sbin/") || p.starts_with("libexec/") {
         return Some(PathBuf::from("usr/").join(p));
     }
 
+    if let Some(mapped) = remap_gcc_path(p, default_lib) {
+        return Some(mapped);
+    }
+
     // glibc-multilib special case
     if let Ok(no_lib32) = p.strip_prefix("lib/32/") {
         return Some(PathBuf::from("usr/lib32/").join(no_lib32));
@@ -224,12 +238,18 @@ fn remap_multilib_path(root: &Path, p: &Path) -> Option<PathBuf> {
     None
 }
 
+fn remap_32_path(root: &Path, p: &Path) -> Option<PathBuf> {
+    remap_gcc_path(p, "lib32").or_else(|| remap_multilib_path(root, p))
+}
+
 fn build_plan(
     paths: HashMap<PathBuf, PriorityKey>,
     paths32: HashMap<PathBuf, PriorityKey>,
+    default_lib: &str,
 ) -> anyhow::Result<HashMap<PathBuf, PathBuf>> {
-    let candidates_native = collect_candidate_paths(paths, remap_native_path)?;
-    let candidates_32 = collect_candidate_paths(paths32, remap_multilib_path)?;
+    let candidates_native =
+        collect_candidate_paths(paths, |root, p| remap_native_path(root, p, default_lib))?;
+    let candidates_32 = collect_candidate_paths(paths32, remap_32_path)?;
 
     let mut all_candidates: HashMap<_, Vec<_>> = HashMap::new();
 
@@ -308,7 +328,7 @@ fn main() -> anyhow::Result<()> {
         paths32 = extend_to_closure(paths32, &refs)?;
     }
 
-    let plan = build_plan(paths, paths32)?;
+    let plan = build_plan(paths, paths32, &attrs.default_lib)?;
 
     let out_dir = env::var("out")?;
 
