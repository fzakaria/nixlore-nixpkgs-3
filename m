From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_06/10]_ezquake:_don=E2=80=99t_use_splitString?=
Date: Mon, 07 Jan 2019 04:25:18 +0000
Message-ID: <53540.patch.e7b9c84a6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <53540@nixpkgs.nixlore.dev>
References: <53540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53540/commits/e7b9c84a6f1efde6404ee730d5c7364f9eaf6b47
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just use wildcardes here with “equake-*-*”
---
 pkgs/games/ezquake/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
index 85433e116fbc..0cd7d21f584a 100644
--- a/pkgs/games/ezquake/default.nix
+++ b/pkgs/games/ezquake/default.nix
@@ -19,13 +19,9 @@ stdenv.mkDerivation rec {
     expat curl jansson libpng libjpeg libGLU_combined libXxf86vm pcre SDL2 vim
   ];
 
-  installPhase = with stdenv.lib; let
-    sys = last (splitString "-" stdenv.hostPlatform.system);
-    arch = head (splitString "-" stdenv.hostPlatform.system);
-  in ''
+  installPhase = ''
     mkdir -p $out/bin
-    find .
-    mv ezquake-${sys}-${arch} $out/bin/ezquake
+    mv ezquake-*-* $out/bin/ezquake
   '';
 
   enableParallelBuilding = true;
