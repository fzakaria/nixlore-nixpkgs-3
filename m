From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/43] bam: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:26 +0000
Message-ID: <11248.patch.6ccf87defe25@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/6ccf87defe2599c7f6d8dc729c4cc7aa0c97352e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bam/default.nix      | 65 ++++++-------------
 1 file changed, 19 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bam/default.nix b/pkgs/development/tools/build-managers/bam/default.nix
index b01d22b524b7..c20431c5e7e0 100644
--- a/pkgs/development/tools/build-managers/bam/default.nix
+++ b/pkgs/development/tools/build-managers/bam/default.nix
@@ -1,62 +1,35 @@
-x@{builderDefsPackage
-  , lua5, python
-  , ...}:
-builderDefsPackage
-(a :
-let
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++
-    [];
+{ stdenv, fetchurl, lua5, python }:
 
-  buildInputs = map (n: builtins.getAttr n x)
-    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
-  sourceInfo = rec {
-    baseName="bam";
-    version="0.4.0";
-    name="${baseName}-${version}";
-    url="http://github.com/downloads/matricks/bam/${name}.tar.bz2";
-    hash="0z90wvyd4nfl7mybdrv9dsd4caaikc6fxw801b72gqi1m9q0c0sn";
-  };
-in
-rec {
-  src = a.fetchurl {
-    url = sourceInfo.url;
-    sha256 = sourceInfo.hash;
-  };
+stdenv.mkDerivation rec {
+  name = "bam-${version}";
+  version = "0.4.0";
 
-  inherit (sourceInfo) name version;
-  inherit buildInputs;
+  src = fetchurl {
+    url = "http://github.com/downloads/matricks/bam/${name}.tar.bz2";
+    sha256 = "0z90wvyd4nfl7mybdrv9dsd4caaikc6fxw801b72gqi1m9q0c0sn";
+  };
 
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["check" "doDeploy"];
+  buildInputs = [ lua5 python ];
 
-  build = a.fullDepEntry ''
-    sh make_unix.sh
-  '' ["minInit" "doUnpack" "addInputs"];
+  buildPhase = ''${stdenv.shell} make_unix.sh'';
 
-  check = a.fullDepEntry ''
-    python scripts/test.py
-  '' ["build" "addInputs"];
+  checkPhase = ''${python.interpreter} scripts/test.py'';
 
-  doDeploy = a.fullDepEntry ''
+  installPhase = ''
     mkdir -p "$out/share/bam"
     cp -r docs examples tests  "$out/share/bam"
     mkdir -p "$out/bin"
     cp bam "$out/bin"
-  '' ["minInit" "defEnsureDir" "build"];
+  '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Yet another build manager";
-    maintainers = with a.lib.maintainers;
+    maintainers = with maintainers;
     [
       raskin
     ];
-    platforms = with a.lib.platforms;
-      linux;
-    license = a.lib.licenses.free;
-  };
-  passthru = {
-    updateInfo = {
-      downloadPage = "http://matricks.github.com/bam/";
-    };
+    platforms = platforms.linux;
+    license = licenses.free;
+    downloadPage = "http://matricks.github.com/bam/";
   };
-}) x
+}
