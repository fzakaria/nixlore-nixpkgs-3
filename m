From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] wxwidgets: fixup file
Date: Sun, 12 Jun 2016 19:59:13 +0000
Message-ID: <16192.patch.71a7a6ecdd40@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/71a7a6ecdd4058fa0f4ea5f5b590d85ec82b0995
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxWidgets/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
index 6f363b2cb37e..311bce5422c5 100644
--- a/pkgs/development/libraries/wxWidgets/default.nix
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgconfig autoconf ];
 
-  patchPhase = if stdenv.isDarwin then ''
+  postPatch = if stdenv.isDarwin then ''
     substituteInPlace configure.in --replace "-framework System" -lSystem
     substituteInPlace build/aclocal/bakefile.m4 --replace /Developer/Tools/SetFile ${setfile}/bin/SetFile
   '' else "";
@@ -51,10 +51,6 @@ stdenv.mkDerivation {
 
   SEARCH_LIB = optionalString withMesa "${mesa}/lib";
 
-  postInstall = "
-    (cd $out/include && ln -s wx-*/* .)
-  ";
-
   patches = [ ./darwin.patch ];
 
   passthru = {inherit gtk compat30 compat28 unicode;};
