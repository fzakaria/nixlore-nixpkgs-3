From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarium: 0.15.0 -> 0.16.1
Date: Sun, 19 Nov 2017 11:06:27 +0000
Message-ID: <31821.patch.38af8ec7208b@nixpkgs.nixlore.dev>
In-Reply-To: <31821@nixpkgs.nixlore.dev>
References: <31821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31821/commits/38af8ec7208b071c2926e5b0d344c645637aca23
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.16-releases contain several useful new features:
https://launchpad.net/stellarium/0.16/0.16.1

I also added myself as maintainer to have more people available if the
package breaks a release.
---
 .../science/astronomy/stellarium/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
index 886a98f2e6b3..32eaa37375f8 100644
--- a/pkgs/applications/science/astronomy/stellarium/default.nix
+++ b/pkgs/applications/science/astronomy/stellarium/default.nix
@@ -1,23 +1,23 @@
 { mkDerivation, lib, fetchurl
 , cmake, freetype, libpng, mesa, gettext, openssl, perl, libiconv
 , qtscript, qtserialport, qttools
-, qtmultimedia
+, qtmultimedia, qtlocation
 }:
 
 mkDerivation rec {
   name = "stellarium-${version}";
-  version = "0.15.0";
+  version = "0.16.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/stellarium/${name}.tar.gz";
-    sha256 = "0il751lgnfkx35h1m8fzwwnrygpxjx2a80gng1i1rbybkykf7l3l";
+    sha256 = "087x6mbcn2yj8d3qi382vfkzgdwmanxzqi5l1x3iranxmx9c40dh";
   };
 
   nativeBuildInputs = [ cmake perl ];
 
   buildInputs = [
     freetype libpng mesa openssl libiconv qtscript qtserialport qttools
-    qtmultimedia
+    qtmultimedia qtlocation
   ];
 
   meta = with lib; {
@@ -26,6 +26,6 @@ mkDerivation rec {
     license = licenses.gpl2;
 
     platforms = platforms.linux; # should be mesaPlatforms, but we don't have qt on darwin
-    maintainers = [ maintainers.peti ];
+    maintainers = with maintainers; [ peti ma27 ];
   };
 }
