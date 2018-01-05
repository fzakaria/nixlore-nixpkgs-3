From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] metabase: 0.27.2 -> 0.28.1
Date: Fri, 05 Jan 2018 12:16:26 +0000
Message-ID: <33460.patch.e9a7a37ac733@nixpkgs.nixlore.dev>
In-Reply-To: <33460@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460/commits/e9a7a37ac7334c80edce68200eebfe4773c971fa
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 0e618fe0c0aa..b827fd2bc53b 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -1,17 +1,17 @@
-{ pkgs, stdenv, lib, fetchurl, makeWrapper, jre }:
+{ pkgs, stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
   name = "metabase-${version}";
-  version = "0.27.2";
+  version = "0.28.1";
 
   jar = fetchurl {
     url = "http://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "1xsd6k362kajbf6sw0pb7zkd686i350fqqin858a5mmjlm5jkci7";
+    sha256 = "1nv3y4pnvzd7lwyj14nmhr3k52qd8hilcjxvd7qr3hb7kzmjvbzk";
   };
 
-  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  phases = "installPhase";
+  unpackPhase = "true";
 
   installPhase = ''
     mkdir -p $out/share/java
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
     makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $out/share/java/metabase.jar"
   '';
 
-  meta = with lib; {
-    description = "Metabase is the easy, open source way for everyone in your company to ask questions and learn from data.";
+  meta = with stdenv.lib; {
+    description = "The easy, open source way for everyone in your company to ask questions and learn from data.";
     homepage = https://metabase.com;
     license = licenses.agpl3;
     maintainers = with maintainers; [ schneefux ];
