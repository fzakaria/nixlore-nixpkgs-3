From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade to latest stable
Date: Tue, 26 May 2015 17:34:08 +0000
Message-ID: <8010.patch.a12dd8f6a1a4@nixpkgs.nixlore.dev>
In-Reply-To: <8010@nixpkgs.nixlore.dev>
References: <8010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8010/commits/a12dd8f6a1a450ea763d546001ef22e62a00e3f0
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded the dependency to oracle's jdk8.
---
 pkgs/development/tools/database/sqldeveloper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/database/sqldeveloper/default.nix b/pkgs/development/tools/database/sqldeveloper/default.nix
index 7c4aefee639b..6668df6a8281 100644
--- a/pkgs/development/tools/database/sqldeveloper/default.nix
+++ b/pkgs/development/tools/database/sqldeveloper/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, makeWrapper, requireFile, unzip, oraclejdk7, bash}:
+{ stdenv, makeWrapper, requireFile, unzip, oraclejdk8, bash}:
 
 stdenv.mkDerivation rec {
-  version = "4.0.3.16.84";
+  version = "4.1.0.19.07";
   name = "sqldeveloper-${version}";
 
   src = requireFile {
     name = "${name}-no-jre.zip";
     url = http://www.oracle.com/technetwork/developer-tools/sql-developer/downloads/index.html;
-    sha256 = "1qbqjkfda7xry716da2hdbbazks96rgyslrw1lw0azmqdp1mir7g";
+    sha256 = "09gr40n4574fw9hg47xi4dk8vwgawzkjzzzj2h5jaicy0fdjkpbx";
   };
 
   buildInputs = [ makeWrapper unzip ];
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     chmod +x $out/sqldeveloper/bin/sqldeveloper
 
     wrapProgram $out/bin/sqldeveloper \
-      --set JAVA_HOME "${oraclejdk7}"
+      --set JAVA_HOME "${oraclejdk8}"
   '';
 
   meta = with stdenv.lib; {
