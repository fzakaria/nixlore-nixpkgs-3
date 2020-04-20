From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] rutorrent: set external dependencies explicitly
Date: Mon, 20 Apr 2020 14:12:20 +0000
Message-ID: <85613.patch.27481723ae1f@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/27481723ae1fe0941a9c261a707128654764e3f3
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index 6a0fac41c0cd..10baf15d6ac3 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -157,11 +157,11 @@ in {
                 $XMLRPCMountPoint = "/RPC2";		// DO NOT DELETE THIS LINE!!! DO NOT COMMENT THIS LINE!!!
 
                 $pathToExternals = array(
-                  "php" 	=> ''',			// Something like /usr/bin/php. If empty, will be found in PATH.
-                  "curl"	=> ''',			// Something like /usr/bin/curl. If empty, will be found in PATH.
-                  "gzip"	=> ''',			// Something like /usr/bin/gzip. If empty, will be found in PATH.
-                  "id"	=> ''',			// Something like /usr/bin/id. If empty, will be found in PATH.
-                  "stat"	=> ''',			// Something like /usr/bin/stat. If empty, will be found in PATH.
+                  "php" 	=> "${pkgs.php}/bin/php",			// Something like /usr/bin/php. If empty, will be found in PATH.
+                  "curl"	=> "${pkgs.curl}/bin/curl",			// Something like /usr/bin/curl. If empty, will be found in PATH.
+                  "gzip"	=> "${pkgs.gzip}/bin/gzip",			// Something like /usr/bin/gzip. If empty, will be found in PATH.
+                  "id"	=> "${pkgs.coreutils}/bin/id",			// Something like /usr/bin/id. If empty, will be found in PATH.
+                  "stat"	=> "${pkgs.coreutils}/bin/stat",			// Something like /usr/bin/stat. If empty, will be found in PATH.
                 );
 
                 $localhosts = array( 			// list of local interfaces
@@ -231,7 +231,6 @@ in {
                 "listen.owner" = config.services.nginx.user;
                 "listen.group" = config.services.nginx.group;
               } // cfg.poolSettings;
-              phpEnv."PATH" = with pkgs; lib.makeBinPath [ php curl procps gzip ];
             };
           };
 
