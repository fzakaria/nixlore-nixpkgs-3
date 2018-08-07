From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Tue, 07 Aug 2018 16:04:29 +0000
Message-ID: <44624.patch.23a289b61437@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624/commits/23a289b61437856d8df7e9f13e70a91310e2a5ed
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to the latest available version ATM:
http://www.oracle.com/technetwork/developer-tools/sql-developer/downloads/index.html

Additionally switch back to OracleJDK, it is officially supported and
far more stable when working with the software:
https://community.oracle.com/docs/DOC-888316#jive_content_id_22_About_OpenJDK_and_Oracle_JDK
---
 pkgs/development/tools/database/sqldeveloper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/database/sqldeveloper/default.nix b/pkgs/development/tools/database/sqldeveloper/default.nix
index f2c756e30f12..8624cefe5f54 100644
--- a/pkgs/development/tools/database/sqldeveloper/default.nix
+++ b/pkgs/development/tools/database/sqldeveloper/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, makeDesktopItem, makeWrapper, requireFile, unzip, openjdk }:
+{ stdenv, makeDesktopItem, makeWrapper, requireFile, unzip, oraclejdk }:
 
 let
-  version = "17.4.1.054.0712";
+  version = "18.2.0.183.1748";
 
   desktopItem = makeDesktopItem {
     name = "sqldeveloper";
@@ -47,7 +47,7 @@ in
         nix-prefetch-url --type sha256 file:///path/to/${name}
     '';
     # obtained by `sha256sum sqldeveloper-${version}-no-jre.zip`
-    sha256 = "7e92ca94d02489002db291c96f1d67f9b2501a8967ff3457103fcf60c1eb154a";
+    sha256 = "0clz2w4ghqczy9sz6j4qqygk20whdwkca192pd3v0dw09875as0k";
   };
 
   buildInputs = [ makeWrapper unzip ];
@@ -55,7 +55,7 @@ in
   buildCommand = ''
     mkdir -p $out/bin
     echo  >$out/bin/sqldeveloper '#! ${stdenv.shell}'
-    echo >>$out/bin/sqldeveloper 'export JAVA_HOME=${openjdk}/lib/openjdk'
+    echo >>$out/bin/sqldeveloper 'export JAVA_HOME=${oraclejdk}'
     echo >>$out/bin/sqldeveloper 'export JDK_HOME=$JAVA_HOME'
     echo >>$out/bin/sqldeveloper "cd $out/lib/${name}/sqldeveloper/bin"
     echo >>$out/bin/sqldeveloper '${stdenv.shell} sqldeveloper "$@"'
