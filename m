From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] plex-media-player: 2.51.0.1048 -> 2.52.0.1051
Date: Mon, 16 Sep 2019 20:31:12 +0000
Message-ID: <68938.patch.05c652cba206@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/05c652cba2067f64eddcefa3bc56c7645110da81
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix          |  6 +++---
 .../video/plex-media-player/deps.nix             | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 9864186d14bd..e296432cc671 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.51.0.1048";
-  vsnHash = "dda6b0b1";
+  version = "2.52.0.1051";
+  vsnHash = "1f84c4dc";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "0yb5vk26rns201razv3adrly2llflgilyqm127a3jb15gb7ny130";
+    sha256 = "0hkhw20cqxw9j5f4m1q9bsg52cmxclcz9347qp2w9zz1k0p0n8ak";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index 2ef17adc7169..4ecee679b2ea 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "168-8a312e779b9a92";
-  webClientDesktopBuildId = "4.24.1-79b9a92";
-  webClientTvBuildId = "4.25.1-8a312e7";
+  webClientBuildId = "171-f635f96564f6ac";
+  webClientDesktopBuildId = "4.27.0-564f6ac";
+  webClientTvBuildId = "4.27.1-f635f96";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "0ji5pz5qhmspifzaxj8wd1xzr6gqbb09i6r548agpsc9s58myn09";
+    sha256 = "0fdmmf3y8d0zx9lw6l3llwryz3wcb8v72zrwzv0s1mn0yd2znayl";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "0sxaci93pbsfmddg5s4j8dz9r5xjf3dnxch3jnqlrqs5ylm62ndn";
+    sha256 = "0dwkizsz9r4h6dlq3qcshqv1anc2h3yd5g5d7hc9dxd37wyjzsag";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "18nhjy4g6sr8qd8nygmp2gz0jdr8hqman5pa70flws614pj3qzb4";
+    sha256 = "1an257wm1rb777xyp8sa6ghrjzam6hfahqqskj4inljggymvxkxs";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "1fvp336rg37g78p3qgm8yyllpvlscfh71ymriv8zv06k1zx77j52";
+    sha256 = "0220mw0r1s4ay8inwvl0bagjv0iddlbm8mv4yaw124grrclhk5yy";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0dh3zghbqk9jk8sl5jmi5ih1qi4lbv8vjp41xi1xd7wjy7v1mk3v";
+    sha256 = "1mz83rbnwncxm178krvbdd8andiba3gfmaajy2gj4api7z97l7ki";
   };
 }
