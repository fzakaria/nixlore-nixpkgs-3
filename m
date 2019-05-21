From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify: sort dependencies
Date: Tue, 21 May 2019 13:39:31 +0000
Message-ID: <61804.patch.780f7b950320@nixpkgs.nixlore.dev>
In-Reply-To: <61804@nixpkgs.nixlore.dev>
References: <61804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61804/commits/780f7b95032054efbf4d20efe42a28c334cafb7b
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index f96d830adae8..a0fac19f7c41 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -22,8 +22,9 @@ let
 
   deps = [
     alsaLib
-    atk
     at-spi2-atk
+    at-spi2-core
+    atk
     cairo
     cups
     curl
@@ -43,6 +44,7 @@ let
     stdenv.cc.cc
     systemd
     xorg.libX11
+    xorg.libxcb
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
@@ -53,9 +55,7 @@ let
     xorg.libXrender
     xorg.libXScrnSaver
     xorg.libXtst
-    xorg.libxcb
     zlib
-    at-spi2-core
   ];
 
 in
