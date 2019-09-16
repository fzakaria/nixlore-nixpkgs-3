From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] plex-media-player: 2.43.0.1015 -> 2.44.0.1018
Date: Mon, 16 Sep 2019 20:31:05 +0000
Message-ID: <68938.patch.b5cd0b45e65a@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/b5cd0b45e65a664cd185f5d0d034b3669944a92f
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index dc26a9f8794b..ba983526bf4b 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.43.0.1015";
-  vsnHash = "c1291c39";
+  version = "2.44.0.1018";
+  vsnHash = "8f77cbb9";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "0hxznvwjal7wcv3a06m6ysimdb2029ywqpj9kfq534fkyks6fr4s";
+    sha256 = "0djwkaknf8idsd4hw0cw174y90wr1h3nadal982g1ids3jkz4w56";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index f9cbc35a7857..b25ffb01400e 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "149-466665d1b12c68";
+  webClientBuildId = "151-ce86ded1b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.9.0-466665d";
+  webClientTvBuildId = "4.11.1-ce86ded";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "1ir1z543hsswsfnxchr8kbw7h9gnhbb11n3qyw2njkyxc7g7m2r8";
+    sha256 = "1pl1qfb9wdfrcsasq66gz85819x4zrknkc7655n78xllly55j28s";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "02zrldnh875k8f03rsf349gsgabx8h46z3sddn4jrwwkwdpnhyr0";
+    sha256 = "1s28lfm96jrghz2c8d4yap3dl6y1gxd0svvdnva6jjl205361a6q";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "18b44rsqqd1ma4rpl2cl6vanw2s6fpnqq6yqxnq3ypxqd5lgzw3c";
+    sha256 = "1k1agr0332hlr5a9xdkfnqpppppwgnmvwd43slw7j5f8r6j4hfsf";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "1mg04kp8w0mpmz2154q2yibl9wfy6gw7g4rvjd1ss9q3q0csy4wr";
+    sha256 = "0xm9shp04ri99fd2lahx5ijf27qhyxji7zsdkm80zwwaqzzb13xw";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "1infhlcrij42rzpabrcz4gpvnkcylxvivj2i9f9ial1l9nyxhgny";
+    sha256 = "0fyk2rvn9mc2xwavmki81yp40d9gz8dd6jajjyhq7mdgsp55xw3b";
   };
 }
