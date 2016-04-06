From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixes
Date: Wed, 06 Apr 2016 06:59:52 +0000
Message-ID: <14489.patch.e94fff2ff076@nixpkgs.nixlore.dev>
In-Reply-To: <14489@nixpkgs.nixlore.dev>
References: <14489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14489/commits/e94fff2ff076c4590088b4a44bd1a06e6b843db6
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 0f1d923cf0f3..d2b64914f325 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -131,7 +131,7 @@ in
         };
       };
 
-      syncthing-inotify = mkIf.useInotify header // {
+      syncthing-inotify = mkIf cfg.useInotify header // {
         description = "Monitor Syncthing using inotify";
         after = [ "syncthing.service" ];
         requires = [ "syncthing.service" ];
@@ -140,7 +140,7 @@ in
           User = cfg.user;
           Group = optionalString (cfg.user == defaultUser) defaultUser;
           PermissionsStartOnly = true;
-          ExecStart = "${pkgs.syncthing-inotify}/bin/syncthing -logflags=0";
+          ExecStart = "${pkgs.syncthing-inotify}/bin/syncthing-inotify -logflags=0";
           Restart = "on-failure";
         };
       };
