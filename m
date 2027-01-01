From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: open port for web UI
Date: Fri, 01 Jan 2027 22:54:23 +0000
Message-ID: <610342.patch.22960cdcb3ac@nixpkgs.nixlore.dev>
In-Reply-To: <610342@nixpkgs.nixlore.dev>
References: <610342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610342/commits/22960cdcb3accadb6b0d6be86da72051fff4b0d2
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 4f5c4fb6bb4e..0f00f42f8db6 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -120,7 +120,10 @@ in
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts =
-        lib.optional cfg.enable 8097 # Music Assistant stream port
+        lib.optionals cfg.enable [
+          8095 # Music Assistant Web UI port
+          8097 # Music Assistant stream port
+        ]
         # https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay/pairing.py#L191
         ++ lib.optionals (lib.elem "airplay" cfg.providers) [
           5000 # AirPlay 1/RAOP
