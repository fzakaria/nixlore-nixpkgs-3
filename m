From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] s/extraDeps/extraBuildInputs/
Date: Sat, 08 Dec 2018 09:27:39 +0000
Message-ID: <51721.patch.bd384479d759@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/bd384479d759e3f0068dfe93a0c881b9c5339101
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index b0e562b2aafd..ff54e3801a8f 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -5,7 +5,7 @@ makeWrapper
 }:
 
 let
-  buildGawkextlibExtension = extension: extraDeps:
+  buildGawkextlibExtension = extension: extraBuildInputs:
     stdenv.mkDerivation rec {
       pname = "gawkextlib-${extension}";
       version = "unstable-2019-11-21";
@@ -19,7 +19,7 @@ let
       nativeBuildInputs =
         [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
 
-      buildInputs = [ gawk ] ++ extraDeps;
+      buildInputs = [ gawk ] ++ extraBuildInputs;
       propagatedBuildInputs = [ gawkextlib ];
 
       configureFlags = [
