From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrift: fix build
Date: Sun, 11 Jun 2017 22:58:52 +0000
Message-ID: <26522.patch.68999b02656d@nixpkgs.nixlore.dev>
In-Reply-To: <26522@nixpkgs.nixlore.dev>
References: <26522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26522/commits/68999b02656d49cd5f02d1de9ad2a367148aa925
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had been broken since 7bf7f1976545666ba958034f7e61062595338f84
---
 pkgs/games/vdrift/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/vdrift/default.nix b/pkgs/games/vdrift/default.nix
index ea3231dbe63e..98fe9d7c6f68 100644
--- a/pkgs/games/vdrift/default.nix
+++ b/pkgs/games/vdrift/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     cp -r --reflink=auto $data data
     chmod -R +w data
     sed -i -e s,/usr/local,$out, SConstruct
+    export CXXFLAGS="$(pkg-config --cflags SDL2_image)"
     scons
   '';
   installPhase = "scons install";
