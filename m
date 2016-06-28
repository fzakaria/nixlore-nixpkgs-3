From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amarok: set MY_BASEDIR_VERSION to avoid DEFAULT_MYSQL_HOME /not/a/real/dir error
Date: Tue, 28 Jun 2016 16:04:32 +0000
Message-ID: <16578.patch.16defe07d4b6@nixpkgs.nixlore.dev>
In-Reply-To: <16578@nixpkgs.nixlore.dev>
References: <16578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16578/commits/16defe07d4b6f0bb26b946926ae9661e97d8aa40
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #15264
---
 pkgs/applications/audio/amarok/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
index f70974427444..d3ee3cd938ff 100644
--- a/pkgs/applications/audio/amarok/default.nix
+++ b/pkgs/applications/audio/amarok/default.nix
@@ -2,7 +2,7 @@
 , qtscriptgenerator, gettext, curl , libxml2, mysql, taglib
 , taglib_extras, loudmouth , kdelibs , qca2, libmtp, liblastfm, libgpod
 , phonon , strigi, soprano, qjson, ffmpeg, libofa, nepomuk_core ? null
-, lz4, lzo, snappy, libaio, pcre
+, lz4, lzo, snappy, libaio, pcre, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     qtscriptgenerator stdenv.cc.libc gettext curl libxml2 mysql.lib
     taglib taglib_extras loudmouth kdelibs phonon strigi soprano qca2
     libmtp liblastfm libgpod qjson ffmpeg libofa nepomuk_core
-    lz4 lzo snappy libaio pcre
+    lz4 lzo snappy libaio pcre makeWrapper
   ];
 
   # This is already fixed upstream, will be release in 2.9
@@ -34,6 +34,13 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = "-DKDE4_BUILD_TESTS=OFF";
 
+  #this avoids the error
+  #MySQLe query failed! (2000) Can't find messagefile '/not/a/real/dir/share/mysql/errmsg.sys' on init
+  #due to mariadb/default.nix setting DEFAULT_MYSQL_HOME
+  postInstall = ''
+    wrapProgram $out/bin/amarok --set MY_BASEDIR_VERSION ${mysql.out}
+  '';
+
   propagatedUserEnvPkgs = [ qtscriptgenerator ];
 
   meta = {
