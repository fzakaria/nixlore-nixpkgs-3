From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: open port for web UI
Date: Fri, 01 Jan 2027 22:15:53 +0000
Message-ID: <610318.patch.748c63c2d583@nixpkgs.nixlore.dev>
In-Reply-To: <610318@nixpkgs.nixlore.dev>
References: <610318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610318/commits/748c63c2d583608e39da00de1335e7a1a9d91899
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 4f5c4fb6bb4e..6b6286eea258 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -120,7 +120,10 @@ in
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts =
-        lib.optional cfg.enable 8097 # Music Assistant stream port
+        lib.optional cfg.enable [
+          8095 # Music Assistant Web UI port
+          8097 # Music Assistant stream port
+        ]
         # https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay/pairing.py#L191
         ++ lib.optionals (lib.elem "airplay" cfg.providers) [
           5000 # AirPlay 1/RAOP
