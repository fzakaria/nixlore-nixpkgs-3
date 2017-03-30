From: "Sigrid" <sigrid.haflinadottir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: 2016-04-18 -> 2017-02-10
Date: Thu, 30 Mar 2017 15:07:55 +0000
Message-ID: <24474.patch.45760d43f32e@nixpkgs.nixlore.dev>
In-Reply-To: <24474@nixpkgs.nixlore.dev>
References: <24474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24474/commits/45760d43f32e185bf8ab9c4208b719271b093976
X-GitHub-Login: hemihydrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/plan9port/default.nix   |  6 +++---
 pkgs/tools/system/plan9port/fontsrv.patch | 11 ++++-------
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 798d6820cf46..c95544fc0a4b 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -8,13 +8,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "plan9port-2016-04-18";
+  name = "plan9port-2017-02-10";
 
   src = fetchgit {
     # Latest, same as on github, google code is old
     url = "https://plan9port.googlesource.com/plan9";
-    rev = "35d43924484b88b9816e40d2f6bff4547f3eec47";
-    sha256 = "1dvg580rkav09fra2gnrzh271b4fw6bgqfv4ib7ds5k3j55ahcdc";
+    rev = "9f34853f7c6b459fb473d75cb78372406f69d7b2";
+    sha256 = "0gjcz254wb78lp1s2l8n9z24avbwfvhgkb1zm9hs8x42qaj3w9sx";
   };
 
   patches = [
diff --git a/pkgs/tools/system/plan9port/fontsrv.patch b/pkgs/tools/system/plan9port/fontsrv.patch
index 49fd9c04231b..c0c77bf885f5 100644
--- a/pkgs/tools/system/plan9port/fontsrv.patch
+++ b/pkgs/tools/system/plan9port/fontsrv.patch
@@ -1,13 +1,10 @@
-diff -r dc0640f14d07 src/cmd/mkfile
---- a/src/cmd/mkfile	Tue Mar 25 23:23:10 2014 -0400
-+++ b/src/cmd/mkfile	Mon Apr 14 22:36:05 2014 +0530
-@@ -4,8 +4,8 @@
- 
+--- a/src/cmd/mkfile	2017-03-30 16:51:52.227921750 +0200
++++ b/src/cmd/mkfile	2017-03-30 16:52:15.904843190 +0200
+@@ -5,7 +5,7 @@
  <$PLAN9/src/mkmany
  
--BUGGERED='CVS|faces|factotum|fontsrv|lp|ip|mailfs|upas|vncv|mnihongo|mpm|index|u9fs|secstore|smugfs|snarfer'
+ BUGGERED='CVS|faces|factotum|lp|ip|mailfs|upas|vncv|mnihongo|mpm|index|u9fs|secstore|smugfs|snarfer'
 -DIRS=lex `ls -l |sed -n 's/^d.* //p' |egrep -v "^($BUGGERED)$"|egrep -v '^lex$'` $FONTSRV
-+BUGGERED='CVS|faces|factotum|lp|ip|mailfs|upas|vncv|mnihongo|mpm|index|u9fs|secstore|smugfs|snarfer'
 +DIRS=lex `ls -l |sed -n 's/^d.* //p' |egrep -v "^($BUGGERED)$"|egrep -v '^lex$'`
  
  <$PLAN9/src/mkdirs
