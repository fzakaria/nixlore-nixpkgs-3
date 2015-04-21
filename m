From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <ertesx@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] compton: Removed unnecessary optimisation flags.
Date: Tue, 21 Apr 2015 23:25:39 +0000
Message-ID: <7507.patch.60c18ca58614@nixpkgs.nixlore.dev>
In-Reply-To: <7507@nixpkgs.nixlore.dev>
References: <7507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7507/commits/60c18ca58614e807898e407a059f998f8d863f14
X-GitHub-Login: ertesx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/compton/default.nix | 1 -
 pkgs/applications/window-managers/compton/git.nix     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/window-managers/compton/default.nix b/pkgs/applications/window-managers/compton/default.nix
index efa820b0b6a2..7efacafd6a1c 100644
--- a/pkgs/applications/window-managers/compton/default.nix
+++ b/pkgs/applications/window-managers/compton/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pkgconfig dbus libconfig libdrm libxml2 mesa pcre
     libXcomposite libXfixes libXdamage libXinerama libXrandr libXrender libXext ];
-  buildFlagsArray = ["CFLAGS=-O3 -fomit-frame-pointer"];
   installFlags = "PREFIX=$(out)";
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/window-managers/compton/git.nix b/pkgs/applications/window-managers/compton/git.nix
index 18325ccc1b47..be2586c9e270 100644
--- a/pkgs/applications/window-managers/compton/git.nix
+++ b/pkgs/applications/window-managers/compton/git.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation {
     pkgconfig
   ];
 
-  buildFlagsArray = ["CFLAGS=-O3 -fomit-frame-pointer"];
   installFlags = "PREFIX=$(out)";
 
   meta = with stdenv.lib; {
