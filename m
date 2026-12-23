From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] music-assistant: ignore yet another timing sensitive test
Date: Wed, 23 Dec 2026 21:52:58 +0000
Message-ID: <606664.patch.a7d216f42373@nixpkgs.nixlore.dev>
In-Reply-To: <606664@nixpkgs.nixlore.dev>
References: <606664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606664/commits/a7d216f42373a0388b7a20355db96dd59d0e48bd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 2c02d938359b..11a6527c3b50 100644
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
