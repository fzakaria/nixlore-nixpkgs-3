From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Update to 0.21.8 & fix ouput path
Date: Wed, 13 Mar 2019 22:35:17 +0000
Message-ID: <57608.patch.e2fae340dbdf@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/e2fae340dbdfc56049d749c7126f8842d801605f
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use pname instead of name.
---
 pkgs/servers/mpd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index fb3980bb2c75..44fc71b2ecd7 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -22,7 +22,7 @@
 
 let
   major = "0.21";
-  minor = "6";
+  minor = "8";
 
   lib = stdenv.lib;
   mkDisable = f: "-D${f}=disabled";
@@ -103,7 +103,7 @@ let
         owner  = "MusicPlayerDaemon";
         repo   = "MPD";
         rev    = "v${version}";
-        sha256 = "14523la9jz16sf267m4a5n3hl3nx5a3ki42j17z7fz668bjw1v9s";
+        sha256 = "1wh2l94072k0n8n7lb4c844azkaw2d9xsxrznv04f0x7p8dldg8x";
       };
 
       buildInputs = [ glib boost ]
@@ -119,7 +119,7 @@ let
         ++ lib.optional (lib.any (x: x == "zeroconf") features_)
           "-Dzeroconf=avahi"
         ++ lib.optional stdenv.isLinux
-          "-Dsystemd_system_unit_dir=$(out)/etc/systemd/system";
+          "-Dsystemd_system_unit_dir=etc/systemd/system";
 
       meta = with stdenv.lib; {
         description = "A flexible, powerful daemon for playing music";
