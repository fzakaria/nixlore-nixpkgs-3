From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] use default phases
Date: Fri, 19 Jul 2019 10:12:18 +0000
Message-ID: <65069.patch.d7534d66c56f@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/d7534d66c56f2b63f4582f53a83d27ce2668e5da
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 capt.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/capt.nix b/capt.nix
index b0918af48331..2ccf5fd94feb 100644
--- a/capt.nix
+++ b/capt.nix
@@ -26,23 +26,11 @@ stdenv.mkDerivation rec {
     cndrvcups-common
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
+  configurePhase = ''
     set -xe
-    mkdir -p $out
-
-    ##HACK: `autoreconf -fi` need write access the directory
-    mkdir -p _build && cd _build
-    cp -r $src/* .
-    chmod -R +w .
 
     for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3
     do
@@ -82,6 +70,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    mkdir -p $out
     # for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3 statusui cngplp
     # do
     #     pushd $_dir
