From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] plex-media-player: 2.45.0.1028 -> 2.47.0.1035
Date: Mon, 16 Sep 2019 20:31:07 +0000
Message-ID: <68938.patch.d120859882f4@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/d120859882f4c4975aad7ee807c8f188e982d14f
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index aee4b54013f2..b63186b98098 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.45.0.1028";
-  vsnHash = "45edbf41";
+  version = "2.47.0.1035";
+  vsnHash = "e74d341b";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "08jki0wd61ixqa2iip99kgraxsih2w30nr9alfhg7dxhmyhnbqsb";
+    sha256 = "1xmrbs38fm1qir52q7harmvbh4h0a5mzrfl8da0h0c32pz3kky46";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index a3c1aaff0d4a..e6c0e16701be 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "153-f23008b1b12c68";
+  webClientBuildId = "159-65a90631b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.13.1-f23008b";
+  webClientTvBuildId = "4.17.1-65a9063";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "0p4d7y70czb2ynfdrp8i1v569y85aqahad1l3i0fcz154a593jx8";
+    sha256 = "1zj5rr9naq6p7gw28j7pg50m8n6hc2bcgnk5yvnlxwki19y9fi51";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "0l6l4w1bb4i2g2azvwbjwy6qxvnlypbnjlmjglmvj572y00y6dpm";
+    sha256 = "0hb03psy60zrmlwvskmbbx1l39lwqghi2anjcc35i64n9vqxjv8y";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "0nk2rscj67xxv3gr10a605lj6rjr3nxwwg8169rw3sdxiahwd5w8";
+    sha256 = "11nvivs3l9shdy8gx6rgpar8il5k5cax1dzrnmgczdbhk4amfbvw";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0qwk0n0wx9s35ih75l9vvxczsxjw0vcglwxlyw1himv72fp0ivqi";
+    sha256 = "1yrplhn3sfyp334kh67x8vwxk6q0n1w310y876d19kb4l555s63f";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0j3v9fpp1gal8nak03prxy8j30g9bn6mp15sv4x625sd8ss01xl5";
+    sha256 = "0z62fq6726z0jlni6cnwcg09awf5m9lckq74bxc026qzzr3i1789";
   };
 }
