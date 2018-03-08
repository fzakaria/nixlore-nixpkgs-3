From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lilypond: consolidate version string
Date: Thu, 08 Mar 2018 05:47:36 +0000
Message-ID: <36490.patch.014f11814e88@nixpkgs.nixlore.dev>
In-Reply-To: <36490@nixpkgs.nixlore.dev>
References: <36490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36490/commits/014f11814e88c9f6a91aa930abf4388db8a34429
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index f312cce19d74..a9d75e76cfd3 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -8,10 +8,8 @@
 }:
 
 stdenv.mkDerivation rec{
-  majorVersion="2.18";
-  minorVersion="2";
-  version="${majorVersion}.${minorVersion}";
   name = "lilypond-${version}";
+  version="2.18.2";
 
   urwfonts = fetchsvn {
     url = "http://svn.ghostscript.com/ghostscript/tags/urw-fonts-1.0.7pre44";
@@ -19,7 +17,7 @@ stdenv.mkDerivation rec{
   };
 
   src = fetchurl {
-    url = "http://download.linuxaudio.org/lilypond/sources/v${majorVersion}/lilypond-${version}.tar.gz";
+    url = "http://download.linuxaudio.org/lilypond/sources/v${stdenv.lib.versions.major version}/lilypond-${version}.tar.gz";
     sha256 = "01xs9x2wjj7w9appaaqdhk15r1xvvdbz9qwahzhppfmhclvp779j";
   };
 
