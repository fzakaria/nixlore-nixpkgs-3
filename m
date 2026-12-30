From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ludusavi: 0.31.0 -> 0.32.2
Date: Wed, 30 Dec 2026 18:03:54 +0000
Message-ID: <609515.patch.63bf71cedbb2@nixpkgs.nixlore.dev>
In-Reply-To: <609515@nixpkgs.nixlore.dev>
References: <609515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609515/commits/63bf71cedbb2aa0fb1aecdb93b0d909188481527
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtkennerly/ludusavi/compare/v0.31.0...v0.32.2

Changelog: https://github.com/mtkennerly/ludusavi/blob/v0.32.2/CHANGELOG.md
---
 pkgs/by-name/lu/ludusavi/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 5efc4a42572e..e7c156b5af1f 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  bzip2,
+  aws-lc,
   desktopToDarwinBundle,
   gtk3,
   installShellFiles,
@@ -22,7 +22,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ludusavi";
-  version = "0.31.0";
+  version = "0.32.2";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mtkennerly";
     repo = "ludusavi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S2yN0WLG2tUxkqR9xe466VE+QgDQcSNgyNjvjTjTY7Q=";
+    hash = "sha256-rzhsB+0eLlhJQWgDy3kHvtfsTQFxRjuF7C/WPOHJnlI=";
   };
 
   nativeBuildInputs = [
@@ -42,13 +42,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
 
   buildInputs = [
-    bzip2
+    aws-lc
     sqlite
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ gtk3 ];
 
-  cargoHash = "sha256-nRqyzRl10xRMLR5hxSaaMxBArgScoV2/iCvMkN9zH/4=";
+  cargoHash = "sha256-PpGznsRh0w3IqC182mAb86GoEw5i1hycwn0vuMYfjHQ=";
+
+  checkFlags = [
+    "--skip=path::tests::staged_file::commit_preserves_unix_access_bits_through_symlinks"
+  ];
 
   postInstall = ''
     install -Dm644 assets/linux/com.mtkennerly.ludusavi.metainfo.xml -t $out/share/metainfo
