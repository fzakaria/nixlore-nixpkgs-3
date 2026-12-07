From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-switch-cli: fix darwin test failures via upstream patches
Date: Mon, 07 Dec 2026 18:46:15 +0000
Message-ID: <598884.patch.153866094a8a@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/153866094a8a0f4c997dcc1ed233a429548a8062
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index e1f8474b54c8..82854b722470 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   versionCheckHook,
   stdenv,
   installShellFiles,
@@ -27,6 +28,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-saKyQZ0cKQolA4PphPFcOjex2vB4UBGh+LlL3c4r4UQ=";
 
+  patches = [
+    # fixes a flaky test: daily_model_buckets_match_usage_detail_source_and_ignore_rollups
+    (fetchpatch2 {
+      # https://github.com/SaladDay/cc-switch-cli/pull/611 (not yet merged)
+      name = "cc-switch-cli-anchor-usage-bucket-rows-to-local-day-boundaries.patch";
+      url = "https://github.com/SaladDay/cc-switch-cli/commit/85656940f59998adfcc334c4f574a49a0708a119.patch?full_index=1";
+      relative = "src-tauri";
+      hash = "sha256-izmIyb0nlP6V6+t7rwyJ1k4cn5fFujXhP9ArUgK/Nv0=";
+    })
+
+    # fixes init_rejects_unsafe_config_dir, which fails on any macOS (/tmp is a symlink)
+    (fetchpatch2 {
+      # https://github.com/SaladDay/cc-switch-cli/pull/632 (not yet merged)
+      name = "cc-switch-cli-report-macos-symlinked-system-dirs.patch";
+      url = "https://github.com/SaladDay/cc-switch-cli/commit/cffefd063bbf2e91edb72fef4ac88dd2cbca6edd.patch?full_index=1";
+      relative = "src-tauri";
+      hash = "sha256-rL3uzSbQOLOYt00JZSkr2NUyqF38XRKFCeb2DZXRuaI=";
+    })
+
+    # fixes the two chflags-based tests, which fail in the darwin nix sandbox (/usr/bin is not mounted)
+    (fetchpatch2 {
+      # https://github.com/SaladDay/cc-switch-cli/pull/631 (not yet merged)
+      name = "cc-switch-cli-set-immutable-flag-with-chflags.patch";
+      url = "https://github.com/SaladDay/cc-switch-cli/commit/a143fb1a949786f77826e888534cf287f08bad51.patch?full_index=1";
+      relative = "src-tauri";
+      hash = "sha256-46FooC7A50RN9Q8RgtVlc0/KPHbhgif72j5ISbVvLhg=";
+    })
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config
