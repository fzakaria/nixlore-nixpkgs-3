From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spotifyd: switch to user service
Date: Fri, 17 Jan 2020 00:19:14 +0000
Message-ID: <77853.patch.e42c4f61935b@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853/commits/e42c4f61935bbd1a819dab45b1d2c1cddbe84cad
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes playback/permission issues

Signed-off-by: William Casarin <jb55@jb55.com>
---
 nixos/modules/services/audio/spotifyd.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index a589153248fe..1cadb0bc2646 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -23,17 +23,14 @@ in
   };
 
   config = mkIf cfg.enable {
-    systemd.services.spotifyd = {
+    systemd.user.services.spotifyd = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" "sound.target" ];
       description = "spotifyd, a Spotify playing daemon";
       serviceConfig = {
-        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
+        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --config-path ${spotifydConf}";
         Restart = "always";
         RestartSec = 12;
-        DynamicUser = true;
-        CacheDirectory = "spotifyd";
-        SupplementaryGroups = ["audio"];
       };
     };
   };
