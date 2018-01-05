From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] metabase: refactor
Date: Fri, 05 Jan 2018 12:16:27 +0000
Message-ID: <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
In-Reply-To: <33460@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460/commits/9e5ead47d6c862219bad9b9e0601a85e632c1d24
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index b827fd2bc53b..90bd5b614dd8 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv, fetchurl, makeWrapper, jre }:
+{ stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
   name = "metabase-${version}";
@@ -14,9 +14,7 @@ stdenv.mkDerivation rec {
   unpackPhase = "true";
 
   installPhase = ''
-    mkdir -p $out/share/java
-    ln -s $jar $out/share/java/metabase.jar
-    makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $out/share/java/metabase.jar"
+    makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $jar"
   '';
 
   meta = with stdenv.lib; {
