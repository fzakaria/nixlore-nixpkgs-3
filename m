From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitsi-meet: drop prosody modules removed upstream
Date: Fri, 18 Dec 2026 21:18:26 +0000
Message-ID: <604412.patch.9b677df3344f@nixpkgs.nixlore.dev>
In-Reply-To: <604412@nixpkgs.nixlore.dev>
References: <604412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604412/commits/9b677df3344f930d4352b234dbb8e41cff6f4e23
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #604382

Assisted-by: omp (anthropic/claude-opus-5-5)
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 8 --------
 nixos/tests/jitsi-meet.nix                     | 3 +++
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index a576c34bca26..36bbbb603f3c 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -305,21 +305,17 @@ in
         }
       ];
       extraModules = [
-        "pubsub"
         "smacks"
-        "speakerstats"
         "external_services"
         "conference_duration"
         "muc_lobby_rooms"
         "muc_breakout_rooms"
-        "av_moderation"
         "muc_hide_all"
         "muc_meeting_id"
         "muc_domain_mapper"
         "muc_rate_limit"
         "limits_exception"
         "persistent_lobby"
-        "room_metadata"
       ];
       extraPluginPaths = [ "${pkgs.jitsi-meet-prosody}/share/prosody-plugins" ];
       extraConfig = lib.mkMerge [
@@ -334,9 +330,6 @@ in
           Component "speakerstats.${cfg.hostName}" "speakerstats_component"
             muc_component = "conference.${cfg.hostName}"
 
-          Component "conferenceduration.${cfg.hostName}" "conference_duration_component"
-            muc_component = "conference.${cfg.hostName}"
-
           Component "endconference.${cfg.hostName}" "end_conference"
             muc_component = "conference.${cfg.hostName}"
 
@@ -383,7 +376,6 @@ in
 
           av_moderation_component = "avmoderation.${cfg.hostName}"
           speakerstats_component = "speakerstats.${cfg.hostName}"
-          conference_duration_component = "conferenceduration.${cfg.hostName}"
           end_conference_component = "endconference.${cfg.hostName}"
 
           lobby_muc = "lobby.${cfg.hostName}"
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index a4435abeeaaa..7b80fce08b4a 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -69,6 +69,9 @@
       server.wait_until_succeeds(
           "journalctl -b -u prosody -o cat | grep -q 'Authenticated as jvb@auth.server'"
       )
+      server.fail(
+          "journalctl -b -u prosody -o cat | grep -E 'Unable to load module|Error initializing module'"
+      )
 
       client.wait_for_unit("network.target")
 
