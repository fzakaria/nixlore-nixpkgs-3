From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] plex-media-player: 2.44.0.1018 -> 2.45.0.1028
Date: Mon, 16 Sep 2019 20:31:06 +0000
Message-ID: <68938.patch.34d62df5cbe4@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/34d62df5cbe4faf2263de63cd9a12e4b86e163cd
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index ba983526bf4b..aee4b54013f2 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.44.0.1018";
-  vsnHash = "8f77cbb9";
+  version = "2.45.0.1028";
+  vsnHash = "45edbf41";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "0djwkaknf8idsd4hw0cw174y90wr1h3nadal982g1ids3jkz4w56";
+    sha256 = "08jki0wd61ixqa2iip99kgraxsih2w30nr9alfhg7dxhmyhnbqsb";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index b25ffb01400e..a3c1aaff0d4a 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "151-ce86ded1b12c68";
+  webClientBuildId = "153-f23008b1b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.11.1-ce86ded";
+  webClientTvBuildId = "4.13.1-f23008b";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "1pl1qfb9wdfrcsasq66gz85819x4zrknkc7655n78xllly55j28s";
+    sha256 = "0p4d7y70czb2ynfdrp8i1v569y85aqahad1l3i0fcz154a593jx8";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1s28lfm96jrghz2c8d4yap3dl6y1gxd0svvdnva6jjl205361a6q";
+    sha256 = "0l6l4w1bb4i2g2azvwbjwy6qxvnlypbnjlmjglmvj572y00y6dpm";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "1k1agr0332hlr5a9xdkfnqpppppwgnmvwd43slw7j5f8r6j4hfsf";
+    sha256 = "0nk2rscj67xxv3gr10a605lj6rjr3nxwwg8169rw3sdxiahwd5w8";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0xm9shp04ri99fd2lahx5ijf27qhyxji7zsdkm80zwwaqzzb13xw";
+    sha256 = "0qwk0n0wx9s35ih75l9vvxczsxjw0vcglwxlyw1himv72fp0ivqi";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0fyk2rvn9mc2xwavmki81yp40d9gz8dd6jajjyhq7mdgsp55xw3b";
+    sha256 = "0j3v9fpp1gal8nak03prxy8j30g9bn6mp15sv4x625sd8ss01xl5";
   };
 }
