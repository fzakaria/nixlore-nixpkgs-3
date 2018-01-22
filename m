From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] quickder: fix python shebangs
Date: Mon, 22 Jan 2018 21:02:03 +0000
Message-ID: <34161.patch.585971600f39@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161/commits/585971600f3946f613704aedbfd97c64839ee611
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/quickder/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/quickder/default.nix b/pkgs/development/libraries/quickder/default.nix
index 98be3b4087b1..77e76ad638ab 100644
--- a/pkgs/development/libraries/quickder/default.nix
+++ b/pkgs/development/libraries/quickder/default.nix
@@ -29,19 +29,21 @@ stdenv.mkDerivation rec {
     pkgconfig
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./CMakeLists.txt \
       --replace "get_version_from_git" "set (Quick-DER_VERSION 1.2) #"
     substituteInPlace ./CMakeLists.txt \
       --replace \$\{ARPA2CM_TOOLCHAIN_DIR} "$out/share/ARPA2CM/toolchain/"
-    '';
+    patchShebangs python/scripts/
+  '';
 
-   cmakeFlags = [ "-DNO_TESTING=ON"
-   		  "-DARPA2CM_TOOLCHAIN_DIR=$out/share/ARPA2CM/toolchain/"
-  		  "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
-  		  "-DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON"
-  		  "-DPACKAGE_NO_PACKAGE_REGISTRY=ON"
-	        ];
+  cmakeFlags = [
+    "-DNO_TESTING=ON"
+    "-DARPA2CM_TOOLCHAIN_DIR=$out/share/ARPA2CM/toolchain/"
+    "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
+    "-DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON"
+    "-DPACKAGE_NO_PACKAGE_REGISTRY=ON"
+  ];
 
   preConfigure = ''
     export PREFIX=$out
