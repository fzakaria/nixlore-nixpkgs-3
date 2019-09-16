From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] plex-media-player: 2.52.0.1051 -> 2.52.1.1054
Date: Mon, 16 Sep 2019 20:31:13 +0000
Message-ID: <68938.patch.7d8516ae7f77@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/7d8516ae7f775c9c87319e83cc5f70b53d0cf844
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index e296432cc671..07dab0fe43db 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.52.0.1051";
-  vsnHash = "1f84c4dc";
+  version = "2.52.1.1054";
+  vsnHash = "86a2dc81";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "0hkhw20cqxw9j5f4m1q9bsg52cmxclcz9347qp2w9zz1k0p0n8ak";
+    sha256 = "10ry15rk3rgpdfdj8ci2c1na9wz6sgqzyap37mj6ahm22vcnvkpw";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index 4ecee679b2ea..2ae54fdd0a5b 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "171-f635f96564f6ac";
+  webClientBuildId = "172-17d1db2564f6ac";
   webClientDesktopBuildId = "4.27.0-564f6ac";
-  webClientTvBuildId = "4.27.1-f635f96";
+  webClientTvBuildId = "4.27.1-17d1db2";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "0fdmmf3y8d0zx9lw6l3llwryz3wcb8v72zrwzv0s1mn0yd2znayl";
+    sha256 = "0k62gn0kc3kd9g0vqdzay8ln98l6kg7hiqhzzbnfhhn531zdh83b";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "0dwkizsz9r4h6dlq3qcshqv1anc2h3yd5g5d7hc9dxd37wyjzsag";
+    sha256 = "1mnw8c8acb0ds7k9hxz85cq3flg8as4izmlxhsm7h42n00dcz3qg";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "1an257wm1rb777xyp8sa6ghrjzam6hfahqqskj4inljggymvxkxs";
+    sha256 = "14h9wsmrkhksvyh22rryqzvcc2dqgxhpj9xfrh0q5m43lldw2afr";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0220mw0r1s4ay8inwvl0bagjv0iddlbm8mv4yaw124grrclhk5yy";
+    sha256 = "0qsic7dv290kvwraa6b6r8ghx22wkbb2hr2b6ix3w56wwc06a1x4";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "1mz83rbnwncxm178krvbdd8andiba3gfmaajy2gj4api7z97l7ki";
+    sha256 = "0jpbszf7q0h482nsqlvyymjlgc2sd4qan6pf7gq3vn0yswkjdaxq";
   };
 }
