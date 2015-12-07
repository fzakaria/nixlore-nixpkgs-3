From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmock: refactor source
Date: Mon, 07 Dec 2015 20:01:49 +0000
Message-ID: <11535.patch.4c1e9ffd12fc@nixpkgs.nixlore.dev>
In-Reply-To: <11535@nixpkgs.nixlore.dev>
References: <11535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11535/commits/4c1e9ffd12fc5d40cfbaca40346f3d81f4259c71
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmock/default.nix | 16 +++++++++-------
 pkgs/development/libraries/gmock/source.nix  | 20 --------------------
 2 files changed, 9 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/gmock/source.nix

diff --git a/pkgs/development/libraries/gmock/default.nix b/pkgs/development/libraries/gmock/default.nix
index 23a7ef43625c..926832dbada6 100644
--- a/pkgs/development/libraries/gmock/default.nix
+++ b/pkgs/development/libraries/gmock/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, cmake, callPackage }:
-let
-  source = callPackage ./source.nix { };
-in
+{ stdenv, cmake, fetchzip }:
+
 stdenv.mkDerivation rec {
-  name = "gmock-${source.version}";
+  name = "gmock-${version}";
+  version = "1.7.0";
 
-  src = source;
+  src = fetchzip {
+    url = "https://googlemock.googlecode.com/files/gmock-${version}.zip";
+    sha256 = "04n9p6pf3mrqsabrsncv32d3fqvd86zmcdq3gyni7liszgfk0paz";
+  };
 
   buildInputs = [ cmake ];
 
@@ -28,5 +30,5 @@ stdenv.mkDerivation rec {
     maintainers = [ stdenv.lib.maintainers.auntie ];
   };
 
-  passthru = { inherit source; };
+  passthru = { source = src; };
 }
diff --git a/pkgs/development/libraries/gmock/source.nix b/pkgs/development/libraries/gmock/source.nix
deleted file mode 100644
index c40a7cc5d4da..000000000000
--- a/pkgs/development/libraries/gmock/source.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ fetchzip, stdenv, unzip, ... }:
-
-stdenv.mkDerivation rec {
-  name = "gmock-src-${version}";
-  version = "1.7.0";
-
-  src = fetchzip {
-    url = "https://googlemock.googlecode.com/files/gmock-${version}.zip";
-    sha256="04n9p6pf3mrqsabrsncv32d3fqvd86zmcdq3gyni7liszgfk0paz";
-  };
-
-  buildInputs = [ unzip ];
-
-  installPhase = ''
-    mkdir $out
-    cp -r * $out
-  '';
-
-  passthru = { inherit version; };
-}
