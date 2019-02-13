From: "Jaka Hudoklin" <jaka@gatehub.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rippled: 0.30.0-rc1 -> 1.1.2, fix build
Date: Wed, 13 Feb 2019 16:56:58 +0000
Message-ID: <55715.patch.c6b911394069@nixpkgs.nixlore.dev>
In-Reply-To: <55715@nixpkgs.nixlore.dev>
References: <55715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55715/commits/c6b9113940695d238cfb6b0f51603c21671ce0ea
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/rippled/default.nix | 49 ++++++++++++++++++++++++--------
 pkgs/top-level/all-packages.nix  |  2 +-
 2 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
index af25da7ae458..e2d641e88118 100644
--- a/pkgs/servers/rippled/default.nix
+++ b/pkgs/servers/rippled/default.nix
@@ -1,26 +1,52 @@
-{ stdenv, fetchFromGitHub, scons, pkgconfig, openssl, protobuf, boost, zlib}:
+{ stdenv, lib, fetchFromGitHub, fetchgit, git, cmake, pkgconfig
+, openssl, protobuf, boost, zlib }:
 
-stdenv.mkDerivation rec {
+with lib;
+
+let
+  repos = [
+    {
+      url = "https://github.com/mellery451/libarchive.git";
+      tag = "e78e48ea4e102fef7f379bc8f10afbfbf25633a6";
+      sha256 = "13gaxhjf4hs2smpwz5q1wwz7pphyd5n8b9000dglfvjwf4h6y7jf";
+    }
+  ];
+in stdenv.mkDerivation rec {
   name = "rippled-${version}";
-  version = "0.30.0-rc1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "ripple";
     repo = "rippled";
     rev = version;
-    sha256 = "0l1dg29mg6wsdkh0lwi2znpl2wcm6bs6d3lswk5g1m1nk2mk7lr7";
+    sha256 = "1vg679vcymrwxxabd32m9r6bv7djgxl7j3qw82rz0zackd51wcii";
   };
 
+  hardeningDisable = ["format"];
+  cmakeFlags = ["-Dstatic=OFF"];
+
+  nativeBuildInputs = [ pkgconfig cmake git ];
+  buildInputs = [ openssl openssl.dev protobuf boost zlib ];
+
   postPatch = ''
-    sed -i -e "s@ENV = dict.*@ENV = os.environ@g" SConstruct
+    ${concatMapStrings (repo: let
+      src = fetchgit {
+        inherit (repo) url sha256;
+        rev = repo.tag;
+        leaveDotGit = true;
+        fetchSubmodules = true;
+      };
+      replaceUrl = repo.replaceUrl or "GIT_REPOSITORY ${repo.url}";
+      replaceTag = repo.replaceTag or "GIT_TAG ${repo.tag}";
+    in ''
+      substituteInPlace CMakeLists.txt --replace "${replaceUrl}" "GIT_REPOSITORY file://${src}"
+      substituteInPlace CMakeLists.txt --replace "${replaceTag}" "GIT_TAG ${repo.tag}"
+    '') repos}
   '';
 
-  nativeBuildInputs = [ pkgconfig scons ];
-  buildInputs = [ openssl protobuf boost zlib ];
-
-  postInstall = ''
-    mkdir -p $out/bin
-    cp build/rippled $out/bin/
+  doCheck = true;
+  checkPhase = ''
+    ./rippled --unittest
   '';
 
   meta = with stdenv.lib; {
@@ -29,6 +55,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ehmry offline ];
     license = licenses.isc;
     platforms = [ "x86_64-linux" ];
-    broken = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d00a87c336d..6be16316d7d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13997,7 +13997,7 @@ in
   };
 
   rippled = callPackage ../servers/rippled {
-    boost = boost159;
+    boost = boost167;
   };
 
   s6 = skawarePackages.s6;
