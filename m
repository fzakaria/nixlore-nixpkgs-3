From: "John Grosen" <jmgrosen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos: modules: spotifyd: use systemd's DynamicUser
Date: Sun, 17 Feb 2019 00:30:25 +0000
Message-ID: <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
In-Reply-To: <55923@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923/commits/0f34725ef1d3a658288eb8bdb3dcf03ae471fefd
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index a8b6e012b55f..f14ba5f62125 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -12,9 +12,9 @@ in
       enable = mkEnableOption "spotifyd, a Spotify playing daemon";
 
       dataDir = mkOption {
-        default = "/var/lib/spotifyd";
-        type = types.path;
-        description = "The directory where spotifyd stores its state.";
+        default = "spotifyd";
+        type = types.str;
+        description = "The directory where spotifyd stores its state, relative to /var/lib/.";
       };
 
       config = mkOption {
@@ -33,24 +33,14 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "sound.target" ];
       description = "spotifyd, a Spotify playing daemon";
-      preStart = ''mkdir -p "${cfg.dataDir}" && chown -R spotifyd:spotifyd "${cfg.dataDir}"'';
       serviceConfig = {
         ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --config ${spotifydConf}";
         Restart = "always";
         RestartSec = 12;
-        User = "spotifyd";
+        DynamicUser = true;
+        StateDirectory = "${cfg.dataDir}";
+        Environment = "HOME=/var/lib/${cfg.dataDir}";
       };
     };
-
-    users = {
-      users.spotifyd = {
-        description = "spotifyd user";
-        group = "spotifyd";
-        extraGroups = [ "audio" ];
-        home = cfg.dataDir;
-      };
-
-      groups.spotifyd = {};
-    };
   };
 }
