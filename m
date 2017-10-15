From: "Heitham Omar" <hhomar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: enable dvb on Linux
Date: Sun, 15 Oct 2017 20:32:04 +0000
Message-ID: <30449.patch.dc60c1e3d0f3@nixpkgs.nixlore.dev>
In-Reply-To: <30449@nixpkgs.nixlore.dev>
References: <30449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30449/commits/dc60c1e3d0f3291c6f45226fb9ad802a85205d5a
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index aacfa9d8874a..680cad1ec252 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -108,6 +108,7 @@ in stdenv.mkDerivation rec {
     (enableFeature dvdnavSupport "dvdnav")
     (enableFeature vaapiSupport "vaapi")
     (enableFeature waylandSupport "wayland")
+    (enableFeature stdenv.isLinux "dvbin")
   ];
 
   configurePhase = ''
