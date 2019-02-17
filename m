From: "John Grosen" <jmgrosen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos: modules: spotifyd: use pkgs.spotifyd instead of manual call
Date: Sun, 17 Feb 2019 00:30:23 +0000
Message-ID: <55923.patch.27e636a75a3f@nixpkgs.nixlore.dev>
In-Reply-To: <55923@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923/commits/27e636a75a3f37ba20eab1bc406b8d801638f918
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 139a9cac13e6..a8b6e012b55f 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -5,7 +5,6 @@ with lib;
 let
   cfg = config.services.spotifyd;
   spotifydConf = pkgs.writeText "spotifyd.conf" cfg.config;
-  spotifyd = pkgs.callPackage (import ../../../../pkgs/applications/audio/spotifyd/default.nix) { };
 in
 {
   options = {
@@ -36,7 +35,7 @@ in
       description = "spotifyd, a Spotify playing daemon";
       preStart = ''mkdir -p "${cfg.dataDir}" && chown -R spotifyd:spotifyd "${cfg.dataDir}"'';
       serviceConfig = {
-        ExecStart = "${spotifyd}/bin/spotifyd --no-daemon --config ${spotifydConf}";
+        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --config ${spotifydConf}";
         Restart = "always";
         RestartSec = 12;
         User = "spotifyd";
