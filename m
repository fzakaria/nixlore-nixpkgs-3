From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] cgminer: add forgotten xorg deps
Date: Sat, 06 Apr 2013 16:42:34 +0000
Message-ID: <452.patch.250af8a28109@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452/commits/250af8a281098de191941433846706305ede06d8
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cgminer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/cgminer/default.nix b/pkgs/applications/misc/cgminer/default.nix
index 8eafe55e4040..a5a5a819223a 100644
--- a/pkgs/applications/misc/cgminer/default.nix
+++ b/pkgs/applications/misc/cgminer/default.nix
@@ -1,5 +1,5 @@
 { fetchgit, stdenv, pkgconfig, libtool, autoconf, automake, 
-  curl, ncurses, amdappsdk, amdadlsdk }:
+  curl, ncurses, amdappsdk, amdadlsdk, xorg }:
 
 stdenv.mkDerivation rec {
   version = "2.11.4";
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
     sha256  = "1vf9agy4vw50cap03qig2y65hdrsdy7cknkzyagv89w5xb230r9a";
   };
 
-  buildInputs = [ autoconf automake pkgconfig libtool curl ncurses amdappsdk amdadlsdk ];
+  buildInputs = [ autoconf automake pkgconfig libtool curl ncurses amdappsdk amdadlsdk xorg.libX11 xorg.libXext xorg.libXinerama ];
   configureScript = "./autogen.sh";
   configureFlags = "--enable-scrypt";
-  NIX_LDFLAGS = "-lgcc_s";
+  NIX_LDFLAGS = "-lgcc_s -lX11 -lXext -lXinerama";
 
   preConfigure = ''
     ln -s ${amdadlsdk}/include/* ADL_SDK/
