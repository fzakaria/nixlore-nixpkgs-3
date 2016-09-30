From: "Chris Van Vranken" <cessationoftime@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash: wrapProgram to provide jre at runtime
Date: Fri, 30 Sep 2016 02:11:32 +0000
Message-ID: <19096.patch.db83745e9577@nixpkgs.nixlore.dev>
In-Reply-To: <19096@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096/commits/db83745e957759d411b69b733d6c00411fdcc833
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
index e8f3ccf747d6..94ed13373d85 100644
--- a/pkgs/tools/misc/logstash/default.nix
+++ b/pkgs/tools/misc/logstash/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, makeWrapper, jre  }:
 
 stdenv.mkDerivation rec {
   version = "2.3.4";
@@ -14,10 +14,22 @@ stdenv.mkDerivation rec {
   dontStrip         = true;
   dontPatchShebangs = true;
 
+  buildInputs = [
+    makeWrapper jre
+  ];
+  
   installPhase = ''
     mkdir -p $out
     cp -r {Gemfile*,vendor,lib,bin} $out
-    mv $out/bin/plugin $out/bin/logstash-plugin
+	
+    wrapProgram $out/bin/logstash \
+       --set JAVA_HOME "${jre}"
+	   
+    wrapProgram $out/bin/rspec \
+       --set JAVA_HOME "${jre}"
+	
+    wrapProgram $out/bin/logstash-plugin \
+       --set JAVA_HOME "${jre}"
   '';
 
   meta = with stdenv.lib; {
