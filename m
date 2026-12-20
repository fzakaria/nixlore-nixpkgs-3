From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meslo-lg: move to finalAttrs and srcs
Date: Sun, 20 Dec 2026 00:59:10 +0000
Message-ID: <604877.patch.baff327f82bc@nixpkgs.nixlore.dev>
In-Reply-To: <604877@nixpkgs.nixlore.dev>
References: <604877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604877/commits/baff327f82bc575e381812597ba6fcb4f81d6216
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meslo-lg/package.nix | 33 +++++++++++-----------------
 1 file changed, 13 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/me/meslo-lg/package.nix b/pkgs/by-name/me/meslo-lg/package.nix
index 0ab363eaf946..0ed13b2c76c9 100644
--- a/pkgs/by-name/me/meslo-lg/package.nix
+++ b/pkgs/by-name/me/meslo-lg/package.nix
@@ -5,35 +5,28 @@
   installFonts,
   unzip,
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "meslo-lg";
   version = "1.2.1";
 
-  meslo-lg = fetchurl {
-    url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${version}/Meslo%20LG%20v${version}.zip";
-    sha256 = "1l08mxlzaz3i5bamnfr49s2k4k23vdm64b8nz2ha33ysimkbgg6h";
-  };
+  srcs = [
+    (fetchurl {
+      url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${finalAttrs.version}/Meslo%20LG%20v${finalAttrs.version}.zip";
+      sha256 = "1l08mxlzaz3i5bamnfr49s2k4k23vdm64b8nz2ha33ysimkbgg6h";
+    })
+    (fetchurl {
+      url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${finalAttrs.version}/Meslo%20LG%20DZ%20v${finalAttrs.version}.zip";
+      sha256 = "0lnbkrvcpgz9chnvix79j6fiz36wj6n46brb7b1746182rl1l875";
+    })
+  ];
 
-  meslo-lg-dz = fetchurl {
-    url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${version}/Meslo%20LG%20DZ%20v${version}.zip";
-    sha256 = "0lnbkrvcpgz9chnvix79j6fiz36wj6n46brb7b1746182rl1l875";
-  };
-in
-stdenv.mkDerivation {
-  inherit pname version;
+  sourceRoot = ".";
 
   nativeBuildInputs = [
     installFonts
     unzip
   ];
 
-  sourceRoot = ".";
-
-  unpackPhase = ''
-    unzip -j ${meslo-lg}
-    unzip -j ${meslo-lg-dz}
-  '';
-
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "1cppf8sk6r5wjnnas9n6iyag6pj9jvaic66lvwpqg3742s5akx6x";
@@ -45,4 +38,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = with lib.platforms; all;
   };
-}
+})
