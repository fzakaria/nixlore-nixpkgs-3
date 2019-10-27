From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] wxGTK: add SEARCH_INCLUDE and SEARCH_LIB to env
Date: Sun, 27 Oct 2019 10:49:04 +0000
Message-ID: <72074.patch.942d915637f0@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/942d915637f01e7c0a507564158e396000ac6913
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/2.8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/2.8/default.nix b/pkgs/development/libraries/wxwidgets/2.8/default.nix
index a49fadc59361..d876b2d45ff8 100644
--- a/pkgs/development/libraries/wxwidgets/2.8/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.8/default.nix
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
   ] ++ optional withMesa "--with-opengl";
 
   # These variables are used by configure to find some dependencies.
-  SEARCH_INCLUDE =
+  env.SEARCH_INCLUDE =
     "${libXinerama.dev}/include ${libSM.dev}/include ${libXxf86vm.dev}/include";
-  SEARCH_LIB =
+  env.SEARCH_LIB =
     "${libXinerama.out}/lib ${libSM.out}/lib ${libXxf86vm.out}/lib "
     + optionalString withMesa "${libGLU.out}/lib ${libGL.out}/lib ";
 
