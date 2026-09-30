From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] music-assistant: 2.11.0rc5 -> 2.11.0rc10
Date: Wed, 30 Sep 2026 16:36:54 +0000
Message-ID: <568727.patch.d66882dd1d4a@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/d66882dd1d4a5c21755d9a17c94dd541616d4c71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.11.0rc5...2.11.0rc10

Changelog: https://github.com/music-assistant/server/releases/tag/2.11.0rc10
---
 pkgs/by-name/mu/music-assistant/frontend.nix    |  4 ++--
 pkgs/by-name/mu/music-assistant/package.nix     | 15 ++++++++-------
 pkgs/by-name/mu/music-assistant/providers.nix   | 17 ++++-------------
 .../mu/music-assistant/update-providers.py      |  1 -
 .../music-assistant/upstream-test-version.patch |  6 +++---
 5 files changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index ab9b02a4890e..4b57a408a2cb 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "music-assistant-frontend";
-  version = "2.17.394";
+  version = "2.17.401";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "frontend";
     tag = finalAttrs.version;
-    hash = "sha256-kmJzIqa8Hg0n8EOVoYINXlwQQa8X+ugvt9aqN7nKlGE=";
+    hash = "sha256-YI0PIf5u8ZLMXPk3XcUA5LWNt9LKtW+PKt8NCS7LEQ8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 68fdd6d5cc2e..3bf1ebcd4d9d 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -26,10 +26,10 @@ let
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
       music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.261";
+        version = "1.1.263";
 
         src = oldAttrs.src.override {
-          hash = "sha256-Obm7pc+gRoMm65fnO8YdfaJUBA/vvDh2j4w/TsAMbZg=";
+          hash = "sha256-7Tc2tnLZ8rp1aZyqAPUQ4a1fUgndRDmTvRYSqFL6I3A=";
         };
       });
 
@@ -53,14 +53,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.11.0rc5";
+  version = "2.11.0rc10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-2FGUuX2iNrhWnhBROMR84Ml/uccy7lHT0atGm7iQtqM=";
+    hash = "sha256-tTh9OpS5oD1+XfMPFcrAf/pyK9r+dXeSSQ5GDRyfs1s=";
   };
 
   patches = [
@@ -235,7 +235,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "bluesound"
       "chromecast"
       "dlna"
-      "fastmcp_server"
       "filesystem_google_drive"
       "filesystem_onedrive"
       "fully_kiosk"
@@ -245,9 +244,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "listenbrainz_scrobble"
       "local_audio"
       "mpd"
-      "msx_bridge"
       "musiccast"
       "opensubsonic"
+      "overcast"
       "plex"
       "plex_connect"
       "profiler"
@@ -290,10 +289,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/kion_music"
     "tests/providers/lifx_entertainment"
     "tests/providers/nicovideo"
+    "tests/providers/qqmusic"
     "tests/providers/samsung_wam"
     "tests/providers/siriusxm"
     "tests/providers/yandex_music"
-    "tests/providers/yandex_smarthome"
     "tests/providers/yandex_station"
     "tests/providers/yandex_ynison"
     "tests/providers/zvuk_music"
@@ -326,6 +325,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # We do not have a full git repo to work with
     "tests/scripts/test_dev_image.py::test_dev_app_bump"
     "tests/scripts/test_release_workflow.py"
+    "tests/scripts/test_unmaintained_providers_issue.py"
     # timing sensitive and racy tests
     "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
     "tests/controllers/music/test_recommendations.py::test_library_row_items_thread_providers_into_underlying_query"
@@ -343,6 +343,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/helpers/test_tags.py::test_async_parse_tags_reaps_hanging_process"
     "tests/providers/airplay/test_stream_session.py::test_an_apple_tv_that_misses_a_flush_or_its_start_is_added_once_more"
     "tests/providers/bluesound/test_track_by_track.py::test_a_wav_track_is_served_as_a_file"
+    "tests/providers/jellyfin/test_playlists.py::test_listing_permissions_have_bounded_concurrency"
     "tests/providers/playlist_metadata/test_ai.py::test_an_unreachable_engine_is_retried_far_longer"
     "tests/providers/sendspin/test_dsp_channel_alignment.py"
     "tests/providers/sendspin/test_multi_channel.py::test_a_speaker_added_to_a_set_and_removed_again_gets_and_loses_its_group"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 8b5e87237753..6b7d7642c1da 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.11.0rc5";
+  version = "2.11.0rc10";
   builtinProviders = [
     "builtin"
     "coverartarchive"
@@ -119,10 +119,6 @@
     ];
     fanarttv = _: [
     ];
-    fastmcp_server =
-      ps: with ps; [
-        fastmcp
-      ];
     feiniu_music = _: [
     ];
     filesystem_google_drive =
@@ -207,11 +203,6 @@
       ps: with ps; [
         python-mpd2
       ];
-    msx_bridge =
-      ps: with ps; [
-        pydantic
-        segno
-      ];
     music_quiz = _: [
     ];
     musicbrainz = _: [
@@ -277,6 +268,8 @@
       ];
     qobuz = _: [
     ];
+    qqmusic = _: [
+    ]; # missing qqmusic-api-python
     radio_playlist = _: [
     ];
     radiobrowser =
@@ -413,8 +406,6 @@
       ps: with ps; [
         segno
       ]; # missing yandex-music, ya-passport-auth
-    yandex_smarthome = _: [
-    ]; # missing ya-passport-auth, ya-dialogs-api
     yandex_station =
       ps: with ps; [
         segno
@@ -449,10 +440,10 @@
     "kion_music"
     "lifx_entertainment"
     "nicovideo"
+    "qqmusic"
     "samsung_wam"
     "siriusxm"
     "yandex_music"
-    "yandex_smarthome"
     "yandex_station"
     "yandex_ynison"
     "zvuk_music"
diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index 11100524c18a..558834fbc049 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -77,7 +77,6 @@ PACKAGE_MAP = {
 
 EXTRA_DEPS = {
     # Those providers cannot guard pydantic behind TYPE_CHECKING
-    "msx_bridge": ["pydantic"],
     "nicovideo": ["pydantic"],
     "ytmusic": [
         # https://github.com/music-assistant/server/blob/2.11.0b7/music_assistant/providers/ytmusic/__init__.py#L158
diff --git a/pkgs/by-name/mu/music-assistant/upstream-test-version.patch b/pkgs/by-name/mu/music-assistant/upstream-test-version.patch
index ddfab38cbd47..a089517ae532 100644
--- a/pkgs/by-name/mu/music-assistant/upstream-test-version.patch
+++ b/pkgs/by-name/mu/music-assistant/upstream-test-version.patch
@@ -2,11 +2,11 @@ diff --git a/tests/conftest.py b/tests/conftest.py
 index 7849543..db6b094 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -9,6 +9,7 @@
+@@ -9,6 +9,6 @@
  from collections.abc import AsyncGenerator, Generator
  from contextlib import asynccontextmanager
- from unittest.mock import AsyncMock, MagicMock
-+from unittest.mock import patch
+-from unittest.mock import AsyncMock, MagicMock, PropertyMock
++from unittest.mock import AsyncMock, MagicMock, PropertyMock, patch
  
  import pytest
  from music_assistant_models import helpers as models_helpers
