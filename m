From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liquidfun: updated url and license
Date: Fri, 25 Jul 2014 13:16:42 +0000
Message-ID: <3373.patch.87cdc61e784a@nixpkgs.nixlore.dev>
In-Reply-To: <3373@nixpkgs.nixlore.dev>
References: <3373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3373/commits/87cdc61e784a9d96628127e84b972661c83f9fb6
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liquidfun/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/liquidfun/default.nix b/pkgs/development/libraries/liquidfun/default.nix
index 02604fb94cf5..994c013c6319 100644
--- a/pkgs/development/libraries/liquidfun/default.nix
+++ b/pkgs/development/libraries/liquidfun/default.nix
@@ -1,15 +1,13 @@
-{ stdenv, requireFile, cmake, mesa, libX11, libXi, ... }:
+{ stdenv, requireFile, cmake, mesa, libX11, libXi }:
 
 let 
   sourceInfo = rec {
     version="1.1.0";
     name="liquidfun-${version}";
-    url="http://github.com/foo/${name}.tar.gz";
+    url="https://github.com/google/liquidfun/releases/download/v${version}/${name}";
     hash="5011a000eacd6202a47317c489e44aa753a833fb562d970e7b8c0da9de01df86";
   };
-
 in
-
 stdenv.mkDerivation rec {
   src = requireFile {
     url = sourceInfo.url;
@@ -43,7 +41,7 @@ stdenv.mkDerivation rec {
     ];
     platforms = with stdenv.lib.platforms;
       linux;
-    license = "bsd";
+    license = stdenv.lib.licenses.bsd2;
     homepage = https://google.github.io/liquidfun/;
   };
 }
