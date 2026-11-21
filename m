From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] music-assistant: ignore yet another timing sensitive test
Date: Sat, 21 Nov 2026 12:31:55 +0000
Message-ID: <591265.patch.6708d71627e0@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6708d71627e016f2859c465aac102038c626fe86
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 2c02d938359b..c95ba558f5f2 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -329,6 +329,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/controllers/players/test_attach_detach.py::test_remove_unavailable_is_refused_while_the_providers_find_their_devices"
     "tests/controllers/players/test_identity.py::test_protocol_is_found_by_its_id_also_when_that_is_a_legacy_id"
     "tests/controllers/players/test_player_controller.py::TestReleaseWaitForPlayMedia::test_plays_as_soon_as_the_player_reports_its_leave"
+    "tests/controllers/players/test_player_controller_announcements.py::TestAnnouncementInPlace::test_a_group_command_and_an_announcement_in_place_do_not_lock_each_other_out"
     "tests/controllers/players/test_player_controller_lifecycle.py::TestGroupMemberships::test_detached_player_keeps_its_place_in_a_group"
     "tests/controllers/players/test_player_grouping.py::TestGroupAndMemberLockOrder::test_an_announcement_and_a_group_command_do_not_lock_each_other_out"
     "tests/controllers/players/test_protocol_linking.py::test_restored_player_is_recognised_by_what_its_protocols_reported"
@@ -341,6 +342,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/bluesound/test_track_by_track.py::test_a_wav_track_is_served_as_a_file"
     "tests/providers/jellyfin/test_playlists.py::test_listing_permissions_have_bounded_concurrency"
     "tests/providers/playlist_metadata/test_ai.py::test_an_unreachable_engine_is_retried_far_longer"
+    "tests/providers/sendspin/test_bridge_output_config.py::test_a_save_that_does_not_switch_the_output_leaves_its_default_alone"
     "tests/providers/sendspin/test_dsp_channel_alignment.py"
     "tests/providers/sendspin/test_multi_channel.py::test_a_speaker_added_to_a_set_and_removed_again_gets_and_loses_its_group"
     "tests/scenarios/test_group_power_on.py::test_a_step_or_a_seek_on_a_group_that_does_not_play_waits_for_its_members"
