From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex: 1.9.6 -> 1.13.2
Date: Wed, 11 Apr 2018 12:34:02 +0000
Message-ID: <38767.patch.2ebfa1e6e805@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767/commits/2ebfa1e6e805b333b91fd1408245cbe5ca5461bc
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 4ce1410e46a7..66f0470322d5 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -2,11 +2,12 @@
 
 let
   name = "plexmediaserver-${version}";
-  version = "1.9.6.4429-23901a099";
+  version = "1.13.2.5154-fd05be322";
 
+  # https://downloads.plex.tv/plex-media-server/1.13.2.5154-fd05be322/plexmediaserver-1.13.2.5154-fd05be322.x86_64.rpm
   src = fetchurl {
     url = "https://downloads.plex.tv/plex-media-server/${version}/${name}.x86_64.rpm";
-    sha256 = "0bmqf8b2d9h2h5q3n4ahs8y6a9aihj63rch7wd82rcr1l9xnqk9d";
+    sha256 = "09hy9xhhv17jbzplyls13xrzaxndlc278amp6k3w8q4j6wpsi6np";
   };
 
   shellScript = content: writeScript "script" "#!${stdenv.shell}\n${content}";
