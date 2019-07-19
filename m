From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] also simplify in common.nix
Date: Fri, 19 Jul 2019 10:12:20 +0000
Message-ID: <65069.patch.b6c9cc792f34@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/b6c9cc792f345b643158780084040ed548289062
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 common.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/common.nix b/common.nix
index 5ba8bff42fd3..11c9c647f4c5 100644
--- a/common.nix
+++ b/common.nix
@@ -24,24 +24,10 @@ stdenv.mkDerivation rec {
     ghostscript
   ];
 
-  phases = [
-    "configPhase"
-    "buildPhase"
-    "installPhase"
-  ];
-
   # install directions based on arch PKGBUILD file
   # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
 
-  configPhase = ''
-    # set -xe
-    mkdir -p $out
-
-    ##HACK: `autoreconf -fi` need write access the directory
-    mkdir -p _build && cd _build
-    cp -r $src/* .
-    chmod -R +w .
-
+  configurePhase = ''
     pushd buftool
       autoreconf -fi
       ./autogen.sh --prefix=$out/usr --libdir=$out/usr/lib
@@ -68,6 +54,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    mkdir -p $out
     for _dir in buftool cngplp backend
     do
         pushd $_dir
