From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nsis: refactor to use scons setup-hook
Date: Wed, 06 Mar 2019 21:32:51 +0000
Message-ID: <56990.patch.dc04edc6aeee@nixpkgs.nixlore.dev>
In-Reply-To: <56990@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990/commits/dc04edc6aeee37d135acc1e7493b316508b28032
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 42 ++++++++++++++-----------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 83448cb4b510..ef097c84d8a9 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -18,30 +18,34 @@ in stdenv.mkDerivation rec {
       sha256 = "1g31vz73x4d3cmsw2wfk43qa06bpqp5815fb5qq9vmwms6hym6y2";
     };
 
+  postUnpack = ''
+    mkdir -p $out/share/nsis
+    cp -avr ${srcWinDistributable}/{Contrib,Include,Plugins,Stubs} \
+      $out/share/nsis
+  '';
+
   nativeBuildInputs = [ scons ];
   buildInputs = [ zlib ];
 
-  phases = [ "unpackPhase" "installPhase" ];
-
-  dontStrip = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/nsis/Contrib $out/share/nsis/Include $out/share/nsis/Plugins $out/share/nsis/Stubs
-    cp -avr ${srcWinDistributable}/Contrib ${srcWinDistributable}/Include ${srcWinDistributable}/Plugins ${srcWinDistributable}/Stubs \
-      $out/share/nsis
+  sconsFlags = [
+    "SKIPSTUBS=all"
+    "SKIPPLUGINS=all"
+    "SKIPUTILS=all"
+    "SKIPMISC=all"
+    "APPEND_CPPPATH=${ZLIB_HOME}/include"
+    "APPEND_LIBPATH=${ZLIB_HOME}/lib"
+    "NSIS_CONFIG_CONST_DATA=no"
+    "STRIP=no"
+  ];
+
+  preBuild = ''
+    sconsFlagsArray+=("PATH=$PATH")
+  '';
 
-    scons \
-      SKIPSTUBS=all SKIPPLUGINS=all SKIPUTILS=all SKIPMISC=all \
-      PATH="$PATH" \
-      APPEND_CPPPATH="${ZLIB_HOME}/include" \
-      APPEND_LIBPATH="${ZLIB_HOME}/lib" \
-      NSIS_CONFIG_CONST_DATA=no \
-      STRIP=no \
-      PREFIX=$out install-compiler
+  prefixKey = "PREFIX=";
+  installTargets = "install-compiler";
 
-    runHook postInstall
-  '';
+  dontStrip = true;
 
   meta = with stdenv.lib; {
     description = "NSIS is a free scriptable win32 installer/uninstaller system that doesn't suck and isn't huge";
