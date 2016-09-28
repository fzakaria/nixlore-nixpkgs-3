From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supercollider: 3.6.6 -> 3.7.2
Date: Wed, 28 Sep 2016 17:35:44 +0000
Message-ID: <19048.patch.88d68844cc9d@nixpkgs.nixlore.dev>
In-Reply-To: <19048@nixpkgs.nixlore.dev>
References: <19048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19048/commits/88d68844cc9da166a4a5184c312e9cf47afde122
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index dcb1f8e7062e..a4c1e46b9fa0 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, fetchurl, cmake, pkgconfig
+{ stdenv, fetchFromGitHub, cmake, pkgconfig
 , libjack2, libsndfile, fftw, curl, gcc
 , libXt, qt55, readline
 , useSCEL ? false, emacs
 }:
-
 let optional = stdenv.lib.optional;
 in
 
@@ -11,10 +10,11 @@ stdenv.mkDerivation rec {
   name = "supercollider-${version}";
   version = "3.7.2";
 
-
-  src = fetchurl {
-    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source-linux.tar.bz2";
-    sha256 = "1mybxcnl7flliz74kdfnvh18v5dwd9zbdsw2kc7wpl4idcly1n0s";
+  src = fetchFromGitHub {
+    owner = "supercollider";
+    repo = "supercollider";
+    rev = "Version-${version}";
+    sha256 = "11khrv6jchs0vv0lv43am8lp0x1rr3h6l2xj9dmwrxcpdayfbalr";
   };
 
   hardeningDisable = [ "stackprotector" ];
