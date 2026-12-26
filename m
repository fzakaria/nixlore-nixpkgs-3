From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] veloren: fix build with rust 1.100
Date: Sat, 26 Dec 2026 20:32:23 +0000
Message-ID: <607759.patch.3ca04cc28c51@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/3ca04cc28c51f843beec972b71fdac8f5f69035b
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ve/veloren/box-patterns.patch | 62 ++++++++++++++++++++++
 pkgs/by-name/ve/veloren/package.nix        |  5 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ve/veloren/box-patterns.patch

diff --git a/pkgs/by-name/ve/veloren/box-patterns.patch b/pkgs/by-name/ve/veloren/box-patterns.patch
new file mode 100644
index 000000000000..c884083e9de5
--- /dev/null
+++ b/pkgs/by-name/ve/veloren/box-patterns.patch
@@ -0,0 +1,62 @@
+From 61cc6fef7bbc1a91a0caca62600c5fc8c3a8f3bf Mon Sep 17 00:00:00 2001
+From: Antonis Tatmichalis <antonistatmichalis@outlook.com>
+Date: Sat, 7 Nov 2026 01:38:32 +0200
+Subject: [PATCH] Prepare for box_patterns removal in stable
+
+---
+ server/src/lib.rs                           | 2 +-
+ server/src/persistence/character_loader.rs  | 2 +-
+ server/src/persistence/character_updater.rs | 4 ++--
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/server/src/lib.rs b/server/src/lib.rs
+index e78fe38748..dd8782b42c 100644
+--- a/server/src/lib.rs
++++ b/server/src/lib.rs
+@@ -4,7 +4,7 @@
+     clippy::needless_pass_by_ref_mut // until we find a better way for specs
+ )]
+ #![deny(clippy::clone_on_ref_ptr)]
+-#![feature(box_patterns, option_zip, const_type_name, slice_partition_dedup)]
++#![feature(deref_patterns, option_zip, const_type_name, slice_partition_dedup)]
+ 
+ pub mod automod;
+ mod character_creator;
+diff --git a/server/src/persistence/character_loader.rs b/server/src/persistence/character_loader.rs
+index 912aa7f71e..d12f6e91c6 100644
+--- a/server/src/persistence/character_loader.rs
++++ b/server/src/persistence/character_loader.rs
+@@ -51,7 +51,7 @@ impl CharacterScreenResponse {
+     pub fn is_err(&self) -> bool {
+         matches!(
+             &self.response_kind,
+-            CharacterScreenResponseKind::CharacterData(box Err(_))
++            CharacterScreenResponseKind::CharacterData(deref!(Err(_)))
+                 | CharacterScreenResponseKind::CharacterList(Err(_))
+                 | CharacterScreenResponseKind::CharacterCreation(Err(_))
+         )
+diff --git a/server/src/persistence/character_updater.rs b/server/src/persistence/character_updater.rs
+index d376b78cc9..360a4edd88 100644
+--- a/server/src/persistence/character_updater.rs
++++ b/server/src/persistence/character_updater.rs
+@@ -422,7 +422,7 @@ fn execute_batch_update(
+     transaction.set_drop_behavior(DropBehavior::Rollback);
+     trace!("Transaction started for character batch update");
+     updates.into_iter().try_for_each(|event| match event {
+-        DatabaseActionKind::UpdateCharacter(box (
++        DatabaseActionKind::UpdateCharacter(deref!((
+             character_id,
+             stats,
+             inventory,
+@@ -430,7 +430,7 @@ fn execute_batch_update(
+             waypoint,
+             active_abilities,
+             map_marker,
+-        )) => super::character::update(
++        ))) => super::character::update(
+             character_id,
+             stats,
+             inventory,
+-- 
+GitLab
+
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 27fd3049aecf..4baa4ef3d1fc 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -52,6 +52,11 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-1qLE1UeP2i0xaOGLniZzdjIkBbme6rctGfcO9Kfoh5E=";
 
+  patches = [
+    # Fix build with rust ≥1.100: https://gitlab.com/veloren/veloren/-/merge_requests/5492
+    ./box-patterns.patch
+  ];
+
   postPatch = ''
     # Fix hashbrown on rust ≥1.95
     # (https://github.com/rust-lang/hashbrown/pull/662)
