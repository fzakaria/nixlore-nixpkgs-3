From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] plex-media-player: 2.48.0.1038 -> 2.49.0.1041
Date: Mon, 16 Sep 2019 20:31:09 +0000
Message-ID: <68938.patch.297542ce6819@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/297542ce68193e11b3659781102a5dbd332cbb4b
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 3c3b1cd53da5..0d26df69540e 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.48.0.1038";
-  vsnHash = "11b21f57";
+  version = "2.49.0.1041";
+  vsnHash = "bf8608f7";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "05vrzpy3xbgghybxx45f5q1cqr9xr9vljp8321qn6pwpyk4k0scc";
+    sha256 = "1xsh0jxa59bvl9j8vqfi61r25x3c71xzjxdaawjxgkxl5cs6ysxz";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index d0fd3ab5f0ab..2504594f4e17 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "162-d8d29131b12c68";
+  webClientBuildId = "164-39a91721b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.19.1-d8d2913";
+  webClientTvBuildId = "4.21.1-39a9172";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "1lbib79g8lswh9ip3knfh0mi1fwqm03h8pdqnkd7f768wj8lspk4";
+    sha256 = "10aw6md2yqjy862zwp3sacfi150k1zlg53w0171vbszfadlh0jsb";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1956w742j2hnj2b5hpy4bc3hv6zvr53xljmslcibhhqrr4v0zzkx";
+    sha256 = "1c6z0lfxdnbf9sghl9517czndmq1srzkxppxg6092y0gb97qhv2m";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "0pdzlx3s2x77nhyk929y42gqx5c19njhz22gmfdas5grkbb19qw8";
+    sha256 = "0k748743q0m65404rsbv8hwr45jkw8z19xm55sm0pirrkn23w57c";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "08rrid1bs87mljp14p6ph93lcg9490llghl7sgq658rg6g2cv2js";
+    sha256 = "17vrxp0pjk9ad7b3xw5s0q3x3wbng9l52vbhrh83dkb5maxrb04n";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0q517dw6gxgpd860iragm7ygaskiyvz26k1bhsvph27lib5a5sbx";
+    sha256 = "0ydk6k5fvc6bpk3i5fs3z4m2aih0wv5zbasgifwmgrqzqr23ac0k";
   };
 }
