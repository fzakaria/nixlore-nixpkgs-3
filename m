From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] music-assistant: update providers
Date: Wed, 23 Dec 2026 16:08:19 +0000
Message-ID: <606534.patch.a87a36420d4b@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/a87a36420d4b265e54f42833975339b0379a73e1
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160819.qE7JU8ePCcysgUUvnMnpdnyo71weyhiDi4p-StHkW4k@z>

---
 pkgs/by-name/mu/music-assistant/providers.nix | 103 +++++++++++-------
 .../mu/music-assistant/update-providers.py    |   1 -
 2 files changed, 62 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0d8261146c2f..6e0be9664c5c 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.16";
+  version = "2.11.1";
   builtins = [
     "builtin"
     "coverartarchive"
@@ -9,15 +9,14 @@
     "itunes_artwork"
     "loudness_analysis"
     "lrclib"
+    "mcp_server"
     "musicbrainz"
     "playlist_metadata"
     "radio_playlist"
     "recommendations"
     "sendspin"
-    "sendspin_source"
     "sync_group"
     "theaudiodb"
-    "universal_player"
     "wikipedia"
   ];
   providers = {
@@ -42,8 +41,10 @@
       ];
     ambient_sounds = ps: [
     ];
-    amplipi = ps: [
-    ]; # missing pyamplipi
+    amplipi =
+      ps: with ps; [
+        pyamplipi
+      ];
     apple_music =
       ps: with ps; [
         pywidevine
@@ -64,24 +65,28 @@
       ps: with ps; [
         aioaudiobookshelf
       ];
+    audiomuse_ai = ps: [
+    ];
     bandcamp =
       ps: with ps; [
         bandcamp-async-api
       ];
-    bbc_sounds =
-      ps: with ps; [
-        pytz
-      ]; # missing auntie-sounds
+    bbc_sounds = ps: [
+    ]; # missing auntie-sounds
     bluesound =
       ps: with ps; [
         pyblu
       ];
+    bookorbit = ps: [
+    ];
     bose_soundtouch =
       ps: with ps; [
         defusedxml
       ];
     builtin = ps: [
     ];
+    cbc_listen = ps: [
+    ];
     chromecast =
       ps: with ps; [
         pychromecast
@@ -99,27 +104,27 @@
         async-upnp-client
         defusedxml
       ];
+    dr_lyd = ps: [
+    ];
     emby = ps: [
     ];
     fanarttv = ps: [
     ];
-    fastmcp_server =
-      ps: with ps; [
-        fastmcp
-      ];
+    feiniu_music = ps: [
+    ];
     filesystem_google_drive =
       ps: with ps; [
         python-google-drive-api
       ];
     filesystem_local = ps: [
     ];
-    filesystem_nfs = ps: [
-    ];
     filesystem_onedrive =
       ps: with ps; [
         onedrive-personal-sdk
       ];
-    filesystem_smb = ps: [
+    filesystem_yandex_disk = ps: [
+    ]; # missing yadisk
+    fip = ps: [
     ];
     fully_kiosk =
       ps: with ps; [
@@ -127,6 +132,8 @@
       ];
     genius_lyrics = ps: [
     ]; # missing lyricsgenius
+    global_player = ps: [
+    ];
     gpodder = ps: [
     ];
     hass =
@@ -143,6 +150,8 @@
     ]; # missing hue-entertainment
     ibroadcast = ps: [
     ]; # missing ibroadcastaio
+    iheartradio = ps: [
+    ];
     internet_archive = ps: [
     ];
     itunes_artwork = ps: [
@@ -153,37 +162,36 @@
       ps: with ps; [
         aiojellyfin
       ];
-    kion_music = ps: [
-    ]; # missing yandex-music
     lastfm_recommendations = ps: [
     ];
     lastfm_scrobble =
       ps: with ps; [
         pylast
       ];
+    lifx_entertainment = ps: [
+    ]; # missing lifx-entertainment
     listenbrainz_scrobble =
       ps: with ps; [
         liblistenbrainz
       ];
     local_audio = ps: [
     ];
+    local_metadata = ps: [
+    ];
     loudness_analysis = ps: [
     ];
     lrclib = ps: [
     ];
     mammamiradio = ps: [
     ];
+    mcp_server = ps: [
+    ];
     milkdrop_visualizer = ps: [
     ];
     mpd =
       ps: with ps; [
         python-mpd2
       ];
-    msx_bridge =
-      ps: with ps; [
-        pydantic
-        segno
-      ];
     music_quiz = ps: [
     ];
     musicbrainz = ps: [
@@ -196,6 +204,8 @@
     ];
     neteasecloudmusic = ps: [
     ];
+    neteasecloudmusic_scrobble = ps: [
+    ];
     nicovideo =
       ps: with ps; [
         pydantic
@@ -214,8 +224,10 @@
       ];
     orf_radiothek = ps: [
     ];
-    overcast = ps: [
-    ];
+    overcast =
+      ps: with ps; [
+        segno
+      ];
     pandora = ps: [
     ];
     party = ps: [
@@ -257,6 +269,10 @@
     ];
     rain_mood = ps: [
     ];
+    raumfeld =
+      ps: with ps; [
+        async-upnp-client
+      ];
     recommendations = ps: [
     ];
     roku_media_assistant =
@@ -272,14 +288,13 @@
       [
         aiosendspin
         av
+        soxr
       ]
       ++ aiosendspin.optional-dependencies.server;
-    sendspin_source =
-      ps: with ps; [
-        soxr
-      ];
+    share_provider = ps: [
+    ];
     siriusxm = ps: [
-    ]; # missing sxm
+    ]; # missing aiosxm
     smart_fades =
       ps: with ps; [
         beat-this
@@ -313,6 +328,8 @@
     sonos =
       ps: with ps; [
         aiosonos
+        async-upnp-client
+        defusedxml
       ];
     sonos_s1 =
       ps: with ps; [
@@ -323,10 +340,8 @@
       ps: with ps; [
         soundcloudpy
       ];
-    spotify =
-      ps: with ps; [
-        pkce
-      ];
+    spotify = ps: [
+    ];
     spotify_connect = ps: [
     ];
     squeezelite =
@@ -339,12 +354,16 @@
       ];
     subsonic_scrobble = ps: [
     ];
+    sunshine_live = ps: [
+    ];
     sverigesradio = ps: [
     ];
     sync_group = ps: [
     ];
     teddycloud = ps: [
     ];
+    telmore = ps: [
+    ];
     test = ps: [
     ];
     theaudiodb = ps: [
@@ -355,12 +374,12 @@
     ];
     universal_group = ps: [
     ];
-    universal_player = ps: [
-    ];
     vban_receiver =
       ps: with ps; [
         aiovban
       ];
+    vrt_max = ps: [
+    ];
     webdav = ps: [
     ];
     wiim =
@@ -370,20 +389,22 @@
       ];
     wikipedia = ps: [
     ];
+    wled_audio_sync = ps: [
+    ];
     yandex_music =
       ps: with ps; [
         segno
       ]; # missing yandex-music, ya-passport-auth
-    yandex_smarthome = ps: [
-    ]; # missing ya-passport-auth, ya-dialogs-api
     yandex_station =
       ps: with ps; [
         segno
       ]; # missing ya-passport-auth
-    yandex_ynison =
+    yandex_ynison = ps: [
+    ]; # missing ya-passport-auth
+    yoto =
       ps: with ps; [
-        segno
-      ]; # missing ya-passport-auth
+        yoto-api
+      ];
     yousee = ps: [
     ];
     ytmusic =
diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index 1befe967b5ba..c4633bcd6b91 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -67,7 +67,6 @@ PACKAGE_MAP = {
 
 EXTRA_DEPS = {
     # Those providers cannot guard pydantic behind TYPE_CHECKING
-    "msx_bridge": ["pydantic"],
     "nicovideo": ["pydantic"],
     "ytmusic": [
         # https://github.com/music-assistant/server/blob/2.5.8/music_assistant/providers/ytmusic/__init__.py#L120
