From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] mkvtoolnix: fix to find boost lib
Date: Sat, 10 Jan 2015 15:14:24 +0000
Message-ID: <5690.patch.27df8a588f58@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/27df8a588f580b72374c2481f09647cc2debf707
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 752554cdcb9ed712813921a12994df99920bab62)
---
 pkgs/applications/video/mkvtoolnix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
index a6c2ff0b822a..b958b5d02a4a 100644
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ b/pkgs/applications/video/mkvtoolnix/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     expat wxGTK zlib ruby gettext pkgconfig curl
   ];
 
+  configureFlags = "--with-boost-libdir=${boost.lib}/lib";
   buildPhase = ''
     ruby ./drake
   '';
