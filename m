From: "fighterhero" <fighterhero@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediathekview 9 -> 13.2.1
Date: Sat, 12 Jan 2019 14:11:14 +0000
Message-ID: <53845.patch.0c516e5c195f@nixpkgs.nixlore.dev>
In-Reply-To: <53845@nixpkgs.nixlore.dev>
References: <53845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53845/commits/0c516e5c195f551b788e8486b3eef47117b69ea9
X-GitHub-Login: fighterhero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/mediathekview/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 93a8d2070542..d19561373bfc 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, jre, unzip }:
+{ stdenv, fetchurl, oraclejre, gnutar }:
 
 stdenv.mkDerivation {
-  name = "mediathekview-9";
+  name = "mediathekview-13.2.1";
   src = fetchurl {
-    url = "mirror://sourceforge/zdfmediathk/MediathekView_9.zip";
-    sha256 = "1wff0igr33z9p1mjw7yvb6658smdwnp22dv8klz0y8qg116wx7a4";
+    url = "https://github.com/mediathekview/MediathekView/releases/download/13.2.1/MediathekView-13.2.1.tar.gz";
+    sha256 = "11wg6klviig0h7pprfaygamsgqr7drqra2s4yxgfak6665033l2a";
   };
   unpackPhase = "true";
 
-  buildInputs = [ unzip ];
+  buildInputs = [ gnutar ];
   
   # Could use some more love
   # Maybe we can also preconfigure locations for vlc and the others.
@@ -16,10 +16,10 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     mkdir -p $out/opt/mediathekview
     cd $out/opt/mediathekview
-    unzip $src
+    tar xf $src --strip 1
     find . -iname '*.exe' -delete
-    sed -i -e 's, java, ${jre}/bin/java,' MediathekView__Linux.sh
-    ln -s $out/opt/mediathekview/MediathekView__Linux.sh $out/bin/mediathekview
+    sed -i -e 's, java, ${oraclejre}/bin/java,' MediathekView.sh
+    ln -s $out/opt/mediathekview/MediathekView.sh $out/bin/mediathekview
   '';
 
   meta = with stdenv.lib; {
