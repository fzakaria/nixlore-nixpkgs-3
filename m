From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] plex-media-player: 2.53.0.1063 -> 2.54.0.1067
Date: Mon, 16 Sep 2019 20:31:16 +0000
Message-ID: <68938.patch.5a90c5da2102@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/5a90c5da210265ef56eabf800a217c4f9688d37c
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix          |  6 +++---
 .../video/plex-media-player/deps.nix             | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 3e6278a72274..8722c664c3b6 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.53.0.1063";
-  vsnHash = "4c40422c";
+  version = "2.54.0.1067";
+  vsnHash = "1a7bc4f6";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "172jj14ym5cl99ncdxiklf9d9ks87ckrvbcs2ick8wd8pjwa9n1a";
+    sha256 = "0ml3qngadmic5z7s0k4glizmfrzg4g3mfnzmmyzpbl0zjzvzh2wb";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index cbb258a7d265..395cc0c5cfc5 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "176-21c9724ca0ff70";
-  webClientDesktopBuildId = "4.26.1-ca0ff70";
-  webClientTvBuildId = "4.29.1-21c9724";
+  webClientBuildId = "179-6104f84e50e175";
+  webClientDesktopBuildId = "4.29.2-e50e175";
+  webClientTvBuildId = "4.29.2-6104f84";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "0l1p5s116h16qhifkcjg1h5wifyl753cndl65nz9z1f3lx5nz3l3";
+    sha256 = "0s27r4aqmk6pmg5ggw7zaf78vxhjv49ndbx0qjary65mn6vy2dpi";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1sfmkgny5sjj0vl4lymp4pzs8v7zsszx8ild0qac7jap81c5qwhn";
+    sha256 = "0a2g8kr253lh1dpl0dldp9q77ywvpv9yax4srkj8w6h5vwj7qxai";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "0bd7gwyrnsv8v1ld5kqb5hwxrjqmf3ziy5xh742jdp0fdvlk7c8p";
+    sha256 = "18nkk3nisfbd6y6008p4xmz0nys5ahkysyi54ly15wqd7d0cpvjd";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "10vchj0d21qh683vgm71mrznw0dq9rfb6166bw2nyqk8rbr73zf7";
+    sha256 = "1s5537mbqbjg5fcgkvicl7ry5qfcl1cmq84qd651bhddnr44r01d";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0amr42mnc7l54ikvq0f86ffbkkhxw29qxhbfmp3g1k66ckpz7dnd";
+    sha256 = "15cb3923zhs6phv5ribzlbv3smm0zv0jjq93s90mrhpnxgczqw16";
   };
 }
