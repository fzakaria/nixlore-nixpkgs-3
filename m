From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <es@ertes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pari: Updated to 2.5.4, fixed GMP and readline support.
Date: Fri, 19 Jul 2013 15:28:23 +0000
Message-ID: <769.patch.6ae39a424236@nixpkgs.nixlore.dev>
In-Reply-To: <769@nixpkgs.nixlore.dev>
References: <769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/769/commits/6ae39a424236b0ce1fec6ba17b25bad2a55da326
X-GitHub-Login: ertes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/pari/default.nix             | 66 ++++++-------------
 1 file changed, 20 insertions(+), 46 deletions(-)

diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
index 43291d792b72..4b6ca161598c 100644
--- a/pkgs/applications/science/math/pari/default.nix
+++ b/pkgs/applications/science/math/pari/default.nix
@@ -1,50 +1,24 @@
-x@{builderDefsPackage
-  , perl, zlib, gmp, readline
-  , ...}:
-builderDefsPackage
-(a :  
-let 
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
-    [];
+{ fetchurl, gmp, readline, stdenv }:
 
-  buildInputs = map (n: builtins.getAttr n x)
-    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
-  sourceInfo = rec {
-    baseName="pari";
-    version="2.5.0";
-    name="${baseName}-${version}";
-    url="http://pari.math.u-bordeaux.fr/pub/pari/unix/${name}.tar.gz";
-    hash="18ipxj4hzj7s3fqz878fiypkzrkbjj8wvbygz9j8c3ya06q27jax";
-  };
-in
-rec {
-  src = a.fetchurl {
-    url = sourceInfo.url;
-    sha256 = sourceInfo.hash;
-  };
-
-  inherit (sourceInfo) name version;
-  inherit buildInputs;
+stdenv.mkDerivation rec {
+    name = "pari-2.5.4";
+    meta = {
+        description = "Computer algebra system for high-performance number theory computations";
+        homepage    = "http://pari.math.u-bordeaux.fr/";
+        license     = "GPLv2+";
+        maintainers = with stdenv.lib.maintainers; [ertes raskin];
+        platforms   = stdenv.lib.platforms.linux;
+    };
 
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["doConfigure" "doMakeInstall"];
-  configureCommand="./Configure";
-      
-  meta = {
-    description = "Computer algebra system for high-performance number theory computations";
-    maintainers = with a.lib.maintainers;
-    [
-      raskin
-    ];
-    platforms = with a.lib.platforms;
-      linux;
-    license = "GPLv2+";
-    homepage = "http://pari.math.u-bordeaux.fr/";
-  };
-  passthru = {
-    updateInfo = {
-      downloadPage = "http://pari.math.u-bordeaux.fr/download.html";
+    src = fetchurl {
+        url = "http://pari.math.u-bordeaux.fr/pub/pari/unix/${name}.tar.gz";
+        sha256 = "0gpsj5n8d1gyl7nq2y915sscs3d334ryrv8qgjdwqf3cr95f2dwz";
     };
-  };
-}) x
 
+    buildInputs = [gmp readline];
+
+    configureScript = "./Configure";
+    configureFlags =
+        "--with-gmp=${gmp} " +
+        "--with-readline=${readline}";
+}
