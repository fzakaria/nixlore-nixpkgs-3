From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dxx-rebirth: prevent infinite loop
Date: Wed, 14 Nov 2018 20:10:36 +0000
Message-ID: <50363.patch.d3751930570a@nixpkgs.nixlore.dev>
In-Reply-To: <50363@nixpkgs.nixlore.dev>
References: <50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50363/commits/d3751930570ae5dcd32d423b9fd384b9958cfb65
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postInstall phase should not run postInstall itself! My mistake in
renaming the old installPhase.
---
 pkgs/games/dxx-rebirth/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/dxx-rebirth/default.nix b/pkgs/games/dxx-rebirth/default.nix
index 3e6bc2dc6f5e..86d233b03785 100644
--- a/pkgs/games/dxx-rebirth/default.nix
+++ b/pkgs/games/dxx-rebirth/default.nix
@@ -42,8 +42,6 @@ in stdenv.mkDerivation rec {
   postInstall = ''
     install -Dm644 ${music} $out/share/games/dxx-rebirth/d2xr-sc55-music.dxa
     install -Dm644 -t $out/share/doc/dxx-rebirth *.txt
-
-    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
