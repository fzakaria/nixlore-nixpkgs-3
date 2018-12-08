From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] Apply suggestions from code review
Date: Sat, 08 Dec 2018 09:27:33 +0000
Message-ID: <51721.patch.956bb4fa6b5a@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/956bb4fa6b5ade213862542d57c6188caf89419c
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/tools/text/gawk/gawk-with-extensions.nix | 4 ++--
 pkgs/tools/text/gawk/gawkextlib.nix           | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
index fd00e01413ee..86e6128aa96d 100644
--- a/pkgs/tools/text/gawk/gawk-with-extensions.nix
+++ b/pkgs/tools/text/gawk/gawk-with-extensions.nix
@@ -1,4 +1,4 @@
-{ runCommand, gawk, extensions ? [ ], makeWrapper }:
+{ runCommand, gawk, extensions ? [], makeWrapper }:
 
 runCommand "gawk-with-extensions" {
   buildInputs = [ makeWrapper gawk ] ++ extensions;
@@ -7,6 +7,6 @@ runCommand "gawk-with-extensions" {
   for i in ${gawk}/bin/*; do
     name="$(basename "$i")"
     makeWrapper $i $out/bin/$name \
-      --suffix AWKLIBPATH : "${gawk}/lib/gawk:''${AWKLIBPATH:-}"
+      --prefix AWKLIBPATH : "${gawk}/lib/gawk:''${AWKLIBPATH:-}"
   done
 ''
diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 66ecfafd6220..33133e2840e0 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -6,12 +6,13 @@
 let
   buildGawkextlibExtension = extension: extraDeps:
     stdenv.mkDerivation rec {
-      name = "gawkextlib-${extension}-2019-11-21";
+      pname = "gawkextlib-${extension}";
+      version = "unstable-2019-11-21";
 
       src = fetchgit {
         url = "git://git.code.sf.net/p/gawkextlib/code";
         rev = "f70f10da2804e4fd0a0bac57736e9c1cf21e345d";
-        sha256 = "sha256-M3bBjOp8OrrOosEDScEgJUEFJPYApaC/do3QYRP6DmU=";
+        sha256 = "0r8fz89n3l4dfszs1980yqj0ah95430lj0y1lb7blfkwxa6c2xik";
       };
 
       nativeBuildInputs =
@@ -64,7 +65,7 @@ let
       };
     };
   gawkextlib = (buildGawkextlibExtension "lib" []).overrideAttrs (old: {
-    configureFlags = null;
+    configureFlags = [];
     buildInputs = [ gawk ];
     postInstall = ''
       cp ../lib/gawkextlib.h $out/lib/.
