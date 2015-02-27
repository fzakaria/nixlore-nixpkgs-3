From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenlive: Add icons to propagatedUserEnvPkgs.
Date: Fri, 27 Feb 2015 13:12:55 +0000
Message-ID: <6587.patch.bf022367015f@nixpkgs.nixlore.dev>
In-Reply-To: <6587@nixpkgs.nixlore.dev>
References: <6587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6587/commits/bf022367015fdaba996206a1213390694935b679
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kdenlive/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kdenlive/default.nix b/pkgs/applications/video/kdenlive/default.nix
index e3e52425ebde..f29ad00ea9e3 100644
--- a/pkgs/applications/video/kdenlive/default.nix
+++ b/pkgs/applications/video/kdenlive/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, frei0r, lib, cmake, qt4, perl, kdelibs, automoc4
 , phonon , makeWrapper, mlt, gettext , qimageblitz, qjson
 , shared_mime_info, soprano, pkgconfig, shared_desktop_ontologies
-, libv4l
+, libv4l, oxygen_icons
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     shared_mime_info soprano
   ];
 
+  propagatedUserEnvPkgs = [ oxygen_icons ];
+
   enableParallelBuilding = true;
 
   postInstall = ''
