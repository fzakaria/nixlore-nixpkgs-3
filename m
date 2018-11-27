From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fixed all feedback from review except changing fetchurl and runHook for pre- and postInstall
Date: Tue, 27 Nov 2018 12:51:08 +0000
Message-ID: <51110.patch.472bc90a69f1@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110/commits/472bc90a69f13b4cd8719b43d663aee38252bf2a
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/mill/default.nix     | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index 598f414ffdf6..6297a002313e 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -1,26 +1,33 @@
-{ stdenv, lib, fetchurl, makeWrapper, jre, gnused }:
+{ stdenv, fetchurl, jre }:
  stdenv.mkDerivation rec {
   name = "mill-${version}";
   version = "0.3.5";
-    src = fetchurl {
-     url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
-     sha256 = "19ka81f6vjr85gd8cadn0fv0i0qcdspx2skslfksklxdxs2gasf8";
+
+  src = fetchurl {
+    url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
+    sha256 = "19ka81f6vjr85gd8cadn0fv0i0qcdspx2skslfksklxdxs2gasf8";
   };
-   propagatedBuildInputs = [ jre ] ;
-  buildInputs = [ makeWrapper gnused ] ;
-   phases = "installPhase";
-   installPhase = ''
+
+  propagatedBuildInputs = [ jre ] ;
+
+  phases = "installPhase";
+
+  installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp ${src} $out/bin/mill
     chmod +x $out/bin/mill
-    ${gnused}/bin/sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/mill
-    ${gnused}/bin/sed -i '0,/mill.MillMain/{s|mill.MillMain|mill.MillMain --no-remote-logging|}' $out/bin/mill
+    sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/mill
+    sed -i '0,/mill.MillMain/{s|mill.MillMain|mill.MillMain --no-remote-logging|}' $out/bin/mill
+    runHook postInstall
   '';
-   meta = with stdenv.lib; {
-    homepage = http://www.lihaoyi.com/mill;
+
+  meta = with stdenv.lib; {
+    homepage = https://www.lihaoyi.com/mill;
     license = licenses.mit;
     description = "A build tool for Scala, Java and more";
     maintainers = with maintainers; [ scalavision ];
     platforms = platforms.unix;
   };
-}
+
+}
\ No newline at end of file
