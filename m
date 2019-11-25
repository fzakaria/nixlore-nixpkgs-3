From: "Kyle Sferrazza" <kyle.sferrazza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ipscan: move jar from share/java to share
Date: Mon, 25 Nov 2019 22:21:17 +0000
Message-ID: <74209.patch.d67f7e00664b@nixpkgs.nixlore.dev>
In-Reply-To: <74209@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209/commits/d67f7e00664ba1508723f42efb439fe4b88d97bc
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ipscan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
index 3515301fff28..9cbe6bbe3c5c 100644
--- a/pkgs/tools/security/ipscan/default.nix
+++ b/pkgs/tools/security/ipscan/default.nix
@@ -15,12 +15,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ makeWrapper jdk ];
 
   installPhase = ''
-    mkdir -p $out/share/java
-    cp usr/lib/ipscan/ipscan-linux64-${version}.jar $out/share/java/${pname}-${version}.jar
+    mkdir -p $out/share
+    cp usr/lib/ipscan/ipscan-linux64-${version}.jar $out/share/${pname}-${version}.jar
 
     makeWrapper ${jre}/bin/java $out/bin/ipscan \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${stdenv.lib.makeLibraryPath [ swt xorg.libXtst ]}" \
-      --add-flags "-Xmx256m -cp $out/share/java/${pname}-${version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
+      --add-flags "-Xmx256m -cp $out/share/${pname}-${version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
 
     mkdir -p $out/share/applications
     cp usr/share/applications/ipscan.desktop $out/share/applications/ipscan.desktop
