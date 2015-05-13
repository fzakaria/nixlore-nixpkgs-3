From: "Mikkel Christiansen" <mikkel@rheosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Use mongo-tool dependencies from `go-packages`.
Date: Wed, 13 May 2015 21:01:53 +0000
Message-ID: <7836.patch.fe5e7644f7fb@nixpkgs.nixlore.dev>
In-Reply-To: <7836@nixpkgs.nixlore.dev>
References: <7836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7836/commits/fe5e7644f7fb234ea62920545de41ca3e53d2b3b
X-GitHub-Login: mschristiansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mongodb-tools/assertions.nix  | 19 -------------------
 pkgs/tools/misc/mongodb-tools/default.nix     |  5 -----
 pkgs/tools/misc/mongodb-tools/goconvey.nix    | 18 ------------------
 .../tools/misc/mongodb-tools/oglematchers.nix | 16 ----------------
 pkgs/tools/misc/mongodb-tools/openssl.nix     | 16 ----------------
 5 files changed, 74 deletions(-)
 delete mode 100644 pkgs/tools/misc/mongodb-tools/assertions.nix
 delete mode 100644 pkgs/tools/misc/mongodb-tools/goconvey.nix
 delete mode 100644 pkgs/tools/misc/mongodb-tools/oglematchers.nix
 delete mode 100644 pkgs/tools/misc/mongodb-tools/openssl.nix

diff --git a/pkgs/tools/misc/mongodb-tools/assertions.nix b/pkgs/tools/misc/mongodb-tools/assertions.nix
deleted file mode 100644
index 37c6b349f449..000000000000
--- a/pkgs/tools/misc/mongodb-tools/assertions.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ goPackages, fetchurl, callPackage }:
-
-with goPackages;
-let
-  oglematchers = callPackage ./oglematchers.nix {};
-in
-buildGoPackage rec {
-  version = "1.4.0";
-  name = "assertions-${version}";
-  goPackagePath = "github.com/smartystreets/assertions";
-  src = fetchurl {
-    name = "${name}.tar.gz";
-    url = "https://github.com/smartystreets/assertions/archive/${version}.tar.gz";
-    sha256 = "1y2rxgj2mj4lqwhbn20ipavh7ap5py1lfpf5kmkb9d3ia2h16sz3";
-  };
-  subPackages = [ "reporting" ];
-  # goTestInputs = [ ogletest ];
-  doCheck = false;
-}
diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index 9e278b386e8b..cec186b8bdde 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -2,11 +2,6 @@
 
 with goPackages;
 
-let
-  goconvey = callPackage ./goconvey.nix {};
-  openssl  = callPackage ./openssl.nix {};
-  oglematchers = callPackage ./oglematchers.nix {};
-in
 buildGoPackage rec {
   version = "r3.1.2";
   name = "mongodb-tools";
diff --git a/pkgs/tools/misc/mongodb-tools/goconvey.nix b/pkgs/tools/misc/mongodb-tools/goconvey.nix
deleted file mode 100644
index d8632dc1355b..000000000000
--- a/pkgs/tools/misc/mongodb-tools/goconvey.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ stdenv, goPackages, fetchFromGitHub, callPackage }:
-
-with goPackages;
-
-buildGoPackage rec {
-  rev = "eb2e83c1df892d2c9ad5a3c85672da30be585dfd";
-  name = "goconvey-${stdenv.lib.strings.substring 0 7 rev}";
-  goPackagePath = "github.com/smartystreets/goconvey";
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "smartystreets";
-    repo = "goconvey";
-    sha256 = "1mmdh2wwf28a9l45jqqzgp8hnll7pfwc8jfdjnw47855km0ls407";
-  };
-  propagatedBuildInputs = [ gls assertions ];
-  subPackages = [ "convey/gotest" ];
-  doCheck = false;
-}
diff --git a/pkgs/tools/misc/mongodb-tools/oglematchers.nix b/pkgs/tools/misc/mongodb-tools/oglematchers.nix
deleted file mode 100644
index 51b469100714..000000000000
--- a/pkgs/tools/misc/mongodb-tools/oglematchers.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, goPackages, fetchgit }:
-
-with goPackages;
-
-buildGoPackage rec {
-  rev = "3ecefc49db07722beca986d9bb71ddd026b133f0";
-  name = "oglematchers-${stdenv.lib.strings.substring 0 7 rev}";
-  goPackagePath = "github.com/jacobsa/oglematchers";
-  src = fetchgit {
-    inherit rev;
-    url = "https://${goPackagePath}.git";
-    sha256 = "0g97imiysd3zxz60d1s83qfyayxaa9ss9y4hpqfkvv52y12zkd27";
-  };
-  #goTestInputs = [ ogletest ];
-  doCheck = false; # infinite recursion
-}
diff --git a/pkgs/tools/misc/mongodb-tools/openssl.nix b/pkgs/tools/misc/mongodb-tools/openssl.nix
deleted file mode 100644
index e11f0ebb3502..000000000000
--- a/pkgs/tools/misc/mongodb-tools/openssl.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, goPackages, fetchFromGitHub, pkgconfig, pkgs }:
-
-with goPackages;
-
-buildGoPackage rec {
-  rev = "4c6dbafa5ec35b3ffc6a1b1e1fe29c3eba2053ec";
-  name = "openssl-10gen-${stdenv.lib.strings.substring 0 7 rev}";
-  goPackagePath = "github.com/spacemonkeygo/openssl";
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "10gen";
-    repo = "openssl";
-    sha256 = "1033c9vgv9lf8ks0qjy0ylsmx1hizqxa6izalma8vi30np6ka6zn";
-  };
-  propagatedBuildInputs = [ spacelog pkgconfig pkgs.openssl ];
-}
