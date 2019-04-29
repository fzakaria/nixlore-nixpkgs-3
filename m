From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-media-player: remove icon file copy to build output
Date: Mon, 29 Apr 2019 23:57:24 +0000
Message-ID: <60444.patch.5f1dc029c00a@nixpkgs.nixlore.dev>
In-Reply-To: <60444@nixpkgs.nixlore.dev>
References: <60444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60444/commits/5f1dc029c00a14f4c3ec430476b93eab9fbb8f10
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-media-player/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 28f20ace0d9c..20684354d095 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -59,11 +59,6 @@ in stdenv.mkDerivation rec {
     ln -s ${webClientTv} build/dependencies/web-client-tv-${webClientTvBuildId}.tar.xz
   '';
 
-  postInstall = ''
-    mkdir -p $out/share/{applications,pixmaps}
-    cp ${src}/resources/images/icon.png $out/share/pixmaps/plex-media-player.png
-  '';
-
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" "-DQTROOT=${qtbase}" ];
 
   meta = with stdenv.lib; {
