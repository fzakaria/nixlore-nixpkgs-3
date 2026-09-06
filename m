From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcap-cli: run all tests including those requiring git-lfs
Date: Sun, 06 Sep 2026 22:25:21 +0000
Message-ID: <560711.patch.b4dd3c78fde4@nixpkgs.nixlore.dev>
In-Reply-To: <560711@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711/commits/b4dd3c78fde4fbc60b1679f58147f4c8db801dce
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcap-cli/package.nix | 30 +++++++++++-----------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
index 9512ed3b65ca..13fa5339ee22 100644
--- a/pkgs/by-name/mc/mcap-cli/package.nix
+++ b/pkgs/by-name/mc/mcap-cli/package.nix
@@ -19,7 +19,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "foxglove";
     repo = "mcap";
     tag = "releases/mcap-cli/v${finalAttrs.version}";
-    hash = "sha256-JHQwbrLkzlBO78cHcUJ/LcnF0lOAcn9JWPIWrkHKnQk=";
+    # The tests read .bag, .db3 and .mcap fixtures that are Git LFS objects, which
+    # a tarball carries only as pointer files.
+    fetchLFS = true;
+    # build.rs embeds the commit hash that `git archive` substitutes for `$Format:%H$`.
+    # Substitute it from the clone instead, then remove .git so the output is reproducible.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      substituteInPlace rust/cli/build.rs --replace-fail '$Format:%H$' "$(git rev-parse HEAD)"
+      rm -rf .git
+    '';
+    hash = "sha256-1UM+sY24vTYTRhwivpsBj4WqoH/s+mobEWcIiU5yc1Q=";
   };
 
   cargoHash = "sha256-Iun3xsMWrFb/xa1NXceOej0l9ErM+LxxoJRQfRkxsCA=";
@@ -28,23 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # build and test only the CLI member.
   buildAndTestSubdir = "rust/cli";
 
-  # The tests these skip read fixtures under testdata/ and tests/conformance/data/, which
-  # are Git LFS objects: a source tarball carries the pointer files, not the payload.
-  # https://github.com/foxglove/mcap/issues/895
-  checkFlags = [
-    "--skip=commands::cat::tests::cat_falls_back_for_summary_channel_with_in_chunk_schema"
-    "--skip=commands::cat::tests::cat_indexed_applies_topic_filter_to_chunk_local_channels"
-    "--skip=commands::cat::tests::cat_indexed_reads_chunk_index_without_message_indexes_and_in_chunk_channels"
-    "--skip=commands::cat::tests::cat_indexed_reads_message_index_with_in_chunk_channels"
-    "--skip=commands::cat::tests::chunk_local_channels_keep_remote_topic_plan_conservative"
-    "--skip=commands::convert::ros1_bag::tests::convert_real_bz2_ros1_bag_fixture"
-    "--skip=commands::convert::ros1_bag::tests::convert_real_uncompressed_ros1_bag_fixture"
-    "--skip=commands::convert::ros2_db3::tests::converts_iron_talker_db3_with_embedded_schemas"
-    "--skip=commands::convert::ros2_db3::tests::rejects_humble_talker_db3_without_embedded_schemas"
-    "--skip=commands::convert::ros2_db3::tests::rejects_humble_talker_db3_without_truncating_existing_output"
-    "--skip=commands::convert::tests::convert_command_handles_noetic_generated_ros1_bags"
-  ];
-
   nativeBuildInputs = [
     installShellFiles
     pkg-config
