From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cataclysm-dda: build the icon only on Darwin
Date: Sun, 21 Jan 2018 15:08:36 +0000
Message-ID: <34107.patch.cf8cd83effe5@nixpkgs.nixlore.dev>
In-Reply-To: <34107@nixpkgs.nixlore.dev>
References: <34107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34107/commits/cf8cd83effe519c0bfc121cd4e3b62dc60cad3fa
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 6ab2b4449b92..550d557e57ef 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     "OSX_MIN=10.6"  # SDL for macOS only supports deploying on 10.6 and above
   ];
 
-  postBuild = ''
+  postBuild = stdenv.lib.optionalString stdenv.isDarwin ''
     # iconutil on macOS is not available in nixpkgs
     png2icns data/osx/AppIcon.icns data/osx/AppIcon.iconset/*
   '';
