From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuxguitar in $out/bin/ folder
Date: Sat, 07 Mar 2015 16:54:50 +0000
Message-ID: <6697.patch.dd71d7b44b99@nixpkgs.nixlore.dev>
In-Reply-To: <6697@nixpkgs.nixlore.dev>
References: <6697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6697/commits/dd71d7b44b99837ec95fa69cfb0f7d5bd37e53d9
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tuxguitar was installed in $out (as per default wrapper script)
Thus installing tuxguitar was not in ~/.nix-profile when installed.

Now tuxguitar appears in ~/.nix-profile when installed.
---
 .../editors/music/tuxguitar/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
index 81c7d2e3e1ed..09d30ad4e17a 100644
--- a/pkgs/applications/editors/music/tuxguitar/default.nix
+++ b/pkgs/applications/editors/music/tuxguitar/default.nix
@@ -17,13 +17,17 @@ in stdenv.mkDerivation rec {
   buildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out
-    cp -r * $out/
+    mkdir -p $out/bin
+    cp -r lib share $out/
+    cp tuxguitar $out/bin/tuxguitar
+    cp tuxguitar.jar $out/lib
 
-    wrapProgram $out/tuxguitar \
+    ln -s $out/share $out/bin/share
+
+    wrapProgram $out/bin/tuxguitar \
       --set JAVA "${jdk}/bin/java" \
-      --prefix LD_LIBRARY_PATH : "${swt}/lib:${alsaLib}/lib" \
-      --prefix CLASSPATH : "${swt}/jars/swt.jar"
+      --prefix LD_LIBRARY_PATH : "$out/lib/:${swt}/lib:${alsaLib}/lib" \
+      --prefix CLASSPATH : "${swt}/jars/swt.jar:$out/lib/tuxguitar.jar:$out/lib/itext.jar"
   '';
 
   meta = with stdenv.lib; {
