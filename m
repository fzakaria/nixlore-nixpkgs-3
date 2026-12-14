From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elan: stop patching toolchains
Date: Mon, 14 Dec 2026 15:07:53 +0000
Message-ID: <602355.patch.82768f3f5108@nixpkgs.nixlore.dev>
In-Reply-To: <602355@nixpkgs.nixlore.dev>
References: <602355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602355/commits/82768f3f5108e62d35764cecf93c8dd7f963a62c
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, elan patched downloaded toolchain binaries similar to
rustup, though this did not extend to the packaged LLVM. This has the
disadvantage that toolchain binaries may stop working after a while
because the libraries they linked to have been garbage collected from
the nix store. When this happens, the toolchains will have to be
redownloaded so they are patched again to the versions of the libraries
currently present on the system.

This commit stops patching the toolchains and instead relies on the user
to either override the toolchain with one packaged in nixpkgs, or to
enable a different solution like `nix-ld`. In this way, elan now behaves
more similarly to `uv` (see also `doc/packages/uv.section.md`).
---
 doc/release-notes/rl-2705.section.md          |  4 ++
 .../0001-dynamically-patchelf-binaries.patch  | 57 -------------------
 pkgs/by-name/el/elan/package.nix              | 26 ---------
 3 files changed, 4 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/el/elan/0001-dynamically-patchelf-binaries.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..ce411d0a97af 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,10 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `elan` no longer patches the Lean toolchain binaries it downloads.
+  In that sense, it is now more similar to how `uv` is packaged than to `rustup`, whose approach it previosly copied.
+  To continue using elan, either enable `nix-ld` or override lean toolchains to ones packaged in nixpkgs.
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/pkgs/by-name/el/elan/0001-dynamically-patchelf-binaries.patch b/pkgs/by-name/el/elan/0001-dynamically-patchelf-binaries.patch
deleted file mode 100644
index f4af07b492ac..000000000000
--- a/pkgs/by-name/el/elan/0001-dynamically-patchelf-binaries.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git a/src/elan-dist/src/component/package.rs b/src/elan-dist/src/component/package.rs
-index c51e76d..ae8159e 100644
---- a/src/elan-dist/src/component/package.rs
-+++ b/src/elan-dist/src/component/package.rs
-@@ -56,6 +56,52 @@ fn unpack_without_first_dir<R: Read>(archive: &mut tar::Archive<R>, path: &Path)
-         entry
-             .unpack(&full_path)
-             .chain_err(|| ErrorKind::ExtractingPackage)?;
-+        nix_patch_if_needed(&full_path)?;
-+    }
-+
-+    Ok(())
-+}
-+
-+fn nix_patch_if_needed(dest_path: &Path) -> Result<()> {
-+    let is_bin = matches!(dest_path.parent(), Some(p) if p.ends_with("bin"));
-+    if !is_bin { return Ok(()) }
-+    let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+        .arg("--set-interpreter")
-+        .arg("@dynamicLinker@")
-+        .arg(dest_path)
-+        .output();
-+
-+    if dest_path.file_name() == Some(::std::ffi::OsStr::new("leanc")) {
-+        use std::os::unix::fs::PermissionsExt;
-+        let new_path = dest_path.with_extension("orig");
-+        ::std::fs::rename(dest_path, &new_path)?;
-+        ::std::fs::write(dest_path, r#"#! @shell@
-+dir="$(dirname "${BASH_SOURCE[0]}")"
-+# use bundled libraries, but not bundled compiler that doesn't know about NIX_LDFLAGS
-+LEAN_CC="${LEAN_CC:-@cc@}" exec -a "$0" "$dir/leanc.orig" "$@" -L"$dir/../lib"
-+"#)?;
-+        ::std::fs::set_permissions(dest_path, ::std::fs::Permissions::from_mode(0o755))?;
-+    } else if dest_path.file_name() == Some(::std::ffi::OsStr::new("lake")) {
-+        // since Lean 4.16.0, `lake` calls `LEAN_CC` directly instead of through `leanc`
-+        use std::os::unix::fs::PermissionsExt;
-+        ::std::fs::write(dest_path.with_file_name("cc"), r#"#! @shell@
-+dir="$(dirname "${BASH_SOURCE[0]}")"
-+# use bundled libraries, but not bundled compiler that doesn't know about NIX_LDFLAGS
-+exec "@cc@" "$@" -L"$dir/../lib"
-+"#)?;
-+        ::std::fs::set_permissions(dest_path.with_file_name("cc"), ::std::fs::Permissions::from_mode(0o755))?;
-+
-+        let new_path = dest_path.with_extension("orig");
-+        ::std::fs::rename(dest_path, &new_path)?;
-+        ::std::fs::write(dest_path, r#"#! @shell@
-+dir="$(dirname "${BASH_SOURCE[0]}")"
-+# use custom `cc`
-+LEAN_CC="${LEAN_CC:-"$dir/cc"}" exec -a "$0" "$dir/lake.orig" "$@"
-+"#)?;
-+        ::std::fs::set_permissions(dest_path, ::std::fs::Permissions::from_mode(0o755))?;
-+    } else if dest_path.file_name() == Some(::std::ffi::OsStr::new("llvm-ar")) {
-+        ::std::fs::remove_file(dest_path)?;
-+        ::std::os::unix::fs::symlink("@ar@", dest_path)?;
-     }
-
-     Ok(())
diff --git a/pkgs/by-name/el/elan/package.nix b/pkgs/by-name/el/elan/package.nix
index 6dc221cf094c..dce5c64ba3d4 100644
--- a/pkgs/by-name/el/elan/package.nix
+++ b/pkgs/by-name/el/elan/package.nix
@@ -1,12 +1,9 @@
 {
   stdenv,
   lib,
-  runCommand,
-  patchelf,
   makeWrapper,
   pkg-config,
   curl,
-  runtimeShell,
   openssl,
   zlib,
   fetchFromGitHub,
@@ -44,29 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "no-self-update" ];
 
-  patches = lib.optionals stdenv.hostPlatform.isLinux [
-    # Run patchelf on the downloaded binaries.
-    # This is necessary because Lean 4 is now dynamically linked.
-    (runCommand "0001-dynamically-patchelf-binaries.patch"
-      {
-        CC = stdenv.cc;
-        cc = "${stdenv.cc}/bin/cc";
-        ar = "${stdenv.cc}/bin/ar";
-        patchelf = patchelf;
-        shell = runtimeShell;
-      }
-      ''
-        export dynamicLinker=$(cat $CC/nix-support/dynamic-linker)
-        substitute ${./0001-dynamically-patchelf-binaries.patch} $out \
-          --subst-var patchelf \
-          --subst-var dynamicLinker \
-          --subst-var cc \
-          --subst-var ar \
-          --subst-var shell
-      ''
-    )
-  ];
-
   postInstall = ''
     pushd $out/bin
     mv elan-init elan
