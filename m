From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] sage: 8.4.beta2 -> 8.4.beta3
Date: Mon, 06 Aug 2018 00:02:19 +0000
Message-ID: <44527.patch.46e653673ec9@nixpkgs.nixlore.dev>
In-Reply-To: <44527@nixpkgs.nixlore.dev>
References: <44527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44527/commits/46e653673ec9a78a9b6bfd9d2acd6d2edd685159
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/math/sage/sage-src.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index 815242a3b27f..e7d5c0cbd16a 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -3,14 +3,14 @@
 , fetchpatch
 }:
 stdenv.mkDerivation rec {
-  version = "8.4.beta2";
+  version = "8.4.beta3";
   name = "sage-src-${version}";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "1mivhk8xgdsi0xgdbvr8lxik7nmqz434fpyh93bvz50vhsqxgx9p";
+    sha256 = "14i2a2dzgcl9wj0067kxy5k1aq4g5yp1mhckghz0qm48ygvp1a4j";
   };
 
   nixPatches = [
@@ -43,17 +43,6 @@ stdenv.mkDerivation rec {
     # https://trac.sagemath.org/ticket/25260
     ./patches/numpy-1.14.3.patch
 
-    # https://trac.sagemath.org/ticket/25862
-    ./patches/eclib-regulator-precision.patch
-    ./patches/eclib-20180710.patch
-
-    # https://trac.sagemath.org/ticket/25567
-    (fetchpatch {
-      name = "pari-2.11.0.patch";
-      url = "https://git.sagemath.org/sage.git/patch/?id=7af4748cab37d651eaa88be501db88f4a5ffc584";
-      sha256 = "13f740ly3c19gcmhjngiycvmc3mcfj61y00i6jv0wmfgpm2z3ank";
-    })
-
     # ntl upgrade
     (fetchpatch {
       name = "lcalc-c++11.patch";
@@ -64,6 +53,8 @@ stdenv.mkDerivation rec {
 
   patches = nixPatches ++ packageUpgradePatches ++ [
     ./patches/known-padics-bug.patch
+
+    # /home/timo/tmp/0003-Revert-Something-related-to-the-sphinxbuild-seems-to.patch
   ];
 
   postPatch = ''
