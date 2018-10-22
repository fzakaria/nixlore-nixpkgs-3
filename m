From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Mon, 22 Oct 2018 21:23:13 +0000
Message-ID: <48841.patch.00ccb8c7a2c2@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841/commits/00ccb8c7a2c23ea5853f4e4a7e41f387554c04da
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix   |  9 +++++++++
 pkgs/applications/science/math/sage/sagenb.nix     | 13 +++++++------
 pkgs/development/python-modules/sphinx/default.nix |  4 ++--
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index be41c7219cc1..5a9bfa651409 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation rec {
     # https://trac.sagemath.org/ticket/26315
     ./patches/giac-1.5.0.patch
 
+
     # https://trac.sagemath.org/ticket/26326
     # needs to be split because there is a merge commit in between
     (fetchSageDiff {
@@ -96,6 +97,14 @@ stdenv.mkDerivation rec {
       rev = "db10d327ade93711da735a599a67580524e6f7b4";
       sha256 = "09v87id25fa5r9snfn4mv79syhc77jxfawj5aizmdpwdmpgxjk1f";
     })
+
+    # https://trac.sagemath.org/ticket/26451
+    (fetchSageDiff {
+      name = "sphinx-1.8.1.patch";
+      base = "8.4";
+      rev = "19b29e552caf792bbd5eb1e335b6072f2125a981";
+      sha256 = "0ja15iz2vcgcz96p8l4il4xs0bg0l4bny0rcc66l00368pb6mz56";
+    })
   ];
 
   patches = nixPatches ++ packageUpgradePatches;
diff --git a/pkgs/applications/science/math/sage/sagenb.nix b/pkgs/applications/science/math/sage/sagenb.nix
index bbd403177f32..bd0e7b59e1e8 100644
--- a/pkgs/applications/science/math/sage/sagenb.nix
+++ b/pkgs/applications/science/math/sage/sagenb.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "sagenb";
-  version = "2018-06-26"; # not 1.0.1 because of new flask syntax
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sagenb";
-    rev = "b360a0172e15501fb0163d02dce713a561fee2af";
-    sha256 = "12anydw0v9w23rbc0a94bqmjhjdir9h820c5zdhipw9ccdcc2jlf";
+    rev = version;
+    sha256 = "1a0zk1i6c8j3blhqnk1rk91sb99mvshv7pnklyj2g6sxpbdhllhg";
   };
 
   propagatedBuildInputs = [
@@ -40,10 +40,11 @@ buildPythonPackage rec {
   doCheck = false;
 
   patches = [
-    # work with latest flask-babel
+    # https://github.com/sagemath/sagenb/pull/461
     (fetchpatch {
-      url = "https://github.com/sagemath/sagenb/commit/ba065eca63dd34a383e4c7ba7561430a90fcd087.patch";
-      sha256 = "1lamzsrgymdd618imrasjp6ivhw2aynh83gkybsd7pm1rzjcq4x8";
+      name = "sphinx-1.8.1.patch";
+      url = "https://github.com/sagemath/sagenb/pull/461/commits/3f458f8260a3624927b6519f1e35576d72a4beec.patch";
+      sha256 = "1s19dk35i0yvxb49d6l76xq861sivn9gqj0r1jb2gyah60n62inr";
     })
   ];
 
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 831c527af0e6..f582892d1113 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -26,11 +26,11 @@
 
 buildPythonPackage rec {
   pname = "sphinx";
-  version = "1.7.9";
+  version = "1.8.2";
   src = fetchPypi {
     pname = "Sphinx";
     inherit version;
-    sha256 = "217a7705adcb573da5bbe1e0f5cab4fa0bd89fd9342c9159121746f593c2d5a4";
+    sha256 = "1sia2h5rfzy76rbsd69ghr8bbidhsjzzinf3f523dcmivp5k41qj";
   };
   LC_ALL = "en_US.UTF-8";
 
