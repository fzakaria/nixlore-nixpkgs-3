From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] various fixes
Date: Wed, 22 Apr 2020 02:37:57 +0000
Message-ID: <85744.patch.96813203a460@nixpkgs.nixlore.dev>
In-Reply-To: <85744@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744/commits/96813203a460d4b050511ff1a6ef8b47d8db2008
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/emulators/dosbox-staging/default.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 70447e65c743..d8f3d4b2777d 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -1,26 +1,23 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, autoconf-archive, automake, pkgconfig, alsaLib, SDL2, SDL2_net, libGL, libGLU, libogg, opusfile }:
+{ stdenv, lib, fetchFromGitHub, autoconf, autoconf-archive, automake, autoreconfHook, pkgconfig, alsaLib, SDL2, SDL2_net, libGL, libGLU, libogg, opusfile }:
 
 stdenv.mkDerivation rec {
   pname = "dosbox-staging";
-  version = "v0.75.0";
+  version = "0.75.0";
 
   src = fetchFromGitHub {
     owner = "dreamer";
     repo = pname;
-    rev = version;
+    rev = "v${version}";
     sha256 = "00n5k2ya7ml55wvrk40p9il01f9k2q2b5g9b20n5zvbgv0d8c5ps";
   };
 
+  enableParallelBuilding = true;
   hardeningDisable = [ "format" ];
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ autoconf autoconf-archive automake SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
-
-  preConfigure = "./autogen.sh";
-
-  preBuild = ''
-    buildFlagsArray=( "CXXFLAGS=-O3 -DNDEBUG" )
-  '';
+  nativeBuildInputs = [ pkgconfig autoconf autoconf-archive automake autoreconfHook ];
+  buildInputs = [ SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
+  
+  CXXFLAGS = "-O3 -DNDEBUG";
 
   postInstall = ''
     mkdir -p $out/share/applications
