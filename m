From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] plex-media-player: 2.49.0.1041 -> 2.50.0.1045
Date: Mon, 16 Sep 2019 20:31:10 +0000
Message-ID: <68938.patch.8441ec3d6c31@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/8441ec3d6c317a1c986527c80236b370a01c8655
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 0d26df69540e..1b70addf7906 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.49.0.1041";
-  vsnHash = "bf8608f7";
+  version = "2.50.0.1045";
+  vsnHash = "37e9e857";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "1xsh0jxa59bvl9j8vqfi61r25x3c71xzjxdaawjxgkxl5cs6ysxz";
+    sha256 = "14jszqik58ikhi207hfwmc05siq6r8f54gfm7q3nvvcgq9ncrd03";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index 2504594f4e17..ca1fc49f0bb9 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "164-39a91721b12c68";
+  webClientBuildId = "166-78faf811b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.21.1-39a9172";
+  webClientTvBuildId = "4.23.1-78faf81";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "10aw6md2yqjy862zwp3sacfi150k1zlg53w0171vbszfadlh0jsb";
+    sha256 = "140xl65mwa43fkjdrk77n5lp8zfk2zbqj7mjzmc2w4g0vdrrvicd";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1c6z0lfxdnbf9sghl9517czndmq1srzkxppxg6092y0gb97qhv2m";
+    sha256 = "1832acwsxcgdnbgaylribv7nmr80kn2k6bimmvq0cwx5c6dp61z0";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "0k748743q0m65404rsbv8hwr45jkw8z19xm55sm0pirrkn23w57c";
+    sha256 = "06184vza9rq6q1shsa2xclvs7f7ir56gs3yp1c8x20w8qfpszmgk";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "17vrxp0pjk9ad7b3xw5s0q3x3wbng9l52vbhrh83dkb5maxrb04n";
+    sha256 = "0c2plqjk65j6810swz76sq7nf02ja06n0761wapaz62c6s3sbwww";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0ydk6k5fvc6bpk3i5fs3z4m2aih0wv5zbasgifwmgrqzqr23ac0k";
+    sha256 = "052b6lr57lmwpmb9wi41hy6795c3p5ka3yr3iizw490481pkzlzc";
   };
 }
