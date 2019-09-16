From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] plex-media-player: 2.50.0.1045 -> 2.51.0.1048
Date: Mon, 16 Sep 2019 20:31:11 +0000
Message-ID: <68938.patch.3ec1e1912fa2@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/3ec1e1912fa2996a3b83480635946c96f896a45f
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix          |  6 +++---
 .../video/plex-media-player/deps.nix             | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 1b70addf7906..9864186d14bd 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.50.0.1045";
-  vsnHash = "37e9e857";
+  version = "2.51.0.1048";
+  vsnHash = "dda6b0b1";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "14jszqik58ikhi207hfwmc05siq6r8f54gfm7q3nvvcgq9ncrd03";
+    sha256 = "0yb5vk26rns201razv3adrly2llflgilyqm127a3jb15gb7ny130";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index ca1fc49f0bb9..2ef17adc7169 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "166-78faf811b12c68";
-  webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.23.1-78faf81";
+  webClientBuildId = "168-8a312e779b9a92";
+  webClientDesktopBuildId = "4.24.1-79b9a92";
+  webClientTvBuildId = "4.25.1-8a312e7";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "140xl65mwa43fkjdrk77n5lp8zfk2zbqj7mjzmc2w4g0vdrrvicd";
+    sha256 = "0ji5pz5qhmspifzaxj8wd1xzr6gqbb09i6r548agpsc9s58myn09";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1832acwsxcgdnbgaylribv7nmr80kn2k6bimmvq0cwx5c6dp61z0";
+    sha256 = "0sxaci93pbsfmddg5s4j8dz9r5xjf3dnxch3jnqlrqs5ylm62ndn";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "06184vza9rq6q1shsa2xclvs7f7ir56gs3yp1c8x20w8qfpszmgk";
+    sha256 = "18nhjy4g6sr8qd8nygmp2gz0jdr8hqman5pa70flws614pj3qzb4";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0c2plqjk65j6810swz76sq7nf02ja06n0761wapaz62c6s3sbwww";
+    sha256 = "1fvp336rg37g78p3qgm8yyllpvlscfh71ymriv8zv06k1zx77j52";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "052b6lr57lmwpmb9wi41hy6795c3p5ka3yr3iizw490481pkzlzc";
+    sha256 = "0dh3zghbqk9jk8sl5jmi5ih1qi4lbv8vjp41xi1xd7wjy7v1mk3v";
   };
 }
