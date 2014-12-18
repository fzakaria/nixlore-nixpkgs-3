From: "William Roe" <git@wjlr.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump logstash-forwarder git version and go to latest
Date: Thu, 18 Dec 2014 00:27:23 +0000
Message-ID: <5377.patch.fe4da34ffd00@nixpkgs.nixlore.dev>
In-Reply-To: <5377@nixpkgs.nixlore.dev>
References: <5377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5377/commits/fe4da34ffd00387059f985607a8ddfbc87f45b6b
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash-forwarder/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/logstash-forwarder/default.nix b/pkgs/tools/misc/logstash-forwarder/default.nix
index 961dbc083352..0874ef38eb3d 100644
--- a/pkgs/tools/misc/logstash-forwarder/default.nix
+++ b/pkgs/tools/misc/logstash-forwarder/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchgit, go_1_1 }:
+{ stdenv, fetchgit, go }:
 stdenv.mkDerivation {
-  name = "logstash-forwarder-20140410";
+  name = "logstash-forwarder-20141216";
   src = fetchgit {
     url = https://github.com/elasticsearch/logstash-forwarder.git;
-    rev = "ec504792108ab6536b45bcf6dff6d26a6b56fef3";
-    sha256 = "309545ceaec171bee997cad260bef1433e041b9f3bfe617d475bcf79924f943d";
+    rev = "6082bd8aaecb2180f5b56f4fb1b2940a6935ef7b";
+    sha256 = "1686rlx5p7d2806cg8y4376m4l7nvg1yjgg52ccrs0v4fnqs6292";
   };
-  buildInputs = [ go_1_1 ];
+  buildInputs = [ go ];
   installPhase = ''
     mkdir -p $out/bin
     cp build/bin/logstash-forwarder $out/bin
@@ -15,6 +15,6 @@ stdenv.mkDerivation {
   meta = {
     license = stdenv.lib.licenses.asl20;
     homepage = https://github.com/elasticsearch/logstash-forwarder;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
