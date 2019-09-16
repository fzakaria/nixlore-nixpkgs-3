From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] plex-media-player: 2.47.0.1035 -> 2.48.0.1038
Date: Mon, 16 Sep 2019 20:31:08 +0000
Message-ID: <68938.patch.51ea5ef8708a@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/51ea5ef8708a3df599af0725861ca8fec6968d31
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index b63186b98098..3c3b1cd53da5 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.47.0.1035";
-  vsnHash = "e74d341b";
+  version = "2.48.0.1038";
+  vsnHash = "11b21f57";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "1xmrbs38fm1qir52q7harmvbh4h0a5mzrfl8da0h0c32pz3kky46";
+    sha256 = "05vrzpy3xbgghybxx45f5q1cqr9xr9vljp8321qn6pwpyk4k0scc";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index e6c0e16701be..d0fd3ab5f0ab 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "159-65a90631b12c68";
+  webClientBuildId = "162-d8d29131b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.17.1-65a9063";
+  webClientTvBuildId = "4.19.1-d8d2913";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "1zj5rr9naq6p7gw28j7pg50m8n6hc2bcgnk5yvnlxwki19y9fi51";
+    sha256 = "1lbib79g8lswh9ip3knfh0mi1fwqm03h8pdqnkd7f768wj8lspk4";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "0hb03psy60zrmlwvskmbbx1l39lwqghi2anjcc35i64n9vqxjv8y";
+    sha256 = "1956w742j2hnj2b5hpy4bc3hv6zvr53xljmslcibhhqrr4v0zzkx";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "11nvivs3l9shdy8gx6rgpar8il5k5cax1dzrnmgczdbhk4amfbvw";
+    sha256 = "0pdzlx3s2x77nhyk929y42gqx5c19njhz22gmfdas5grkbb19qw8";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "1yrplhn3sfyp334kh67x8vwxk6q0n1w310y876d19kb4l555s63f";
+    sha256 = "08rrid1bs87mljp14p6ph93lcg9490llghl7sgq658rg6g2cv2js";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0z62fq6726z0jlni6cnwcg09awf5m9lckq74bxc026qzzr3i1789";
+    sha256 = "0q517dw6gxgpd860iragm7ygaskiyvz26k1bhsvph27lib5a5sbx";
   };
 }
