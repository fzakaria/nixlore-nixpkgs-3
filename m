From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] exiv2: improve expression after 0.26 -> 0.27
Date: Sat, 17 Nov 2018 13:48:37 +0000
Message-ID: <50496.patch.afb07b4c174b@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496/commits/afb07b4c174b1b35171742e422a5ce72118d43d5
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly run test and remove additionally installed stuff.
---
 pkgs/development/libraries/exiv2/default.nix | 32 ++++++++++++++++++--
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index ecd11659c885..d0e406ad81d9 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, fetchurl, fetchFromGitHub, zlib, expat, gettext
-, cmake }:
+{ stdenv, fetchurl, fetchFromGitHub, zlib, expat, cmake
+, which, libxml2, python3
+}:
 
 stdenv.mkDerivation rec {
   name = "exiv2-${version}";
@@ -14,9 +15,34 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ gettext cmake ];
+  nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [ zlib expat ];
 
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  # Test setup found by inspecting ${src}/.travis/run.sh; problems without cmake.
+  checkTarget = "tests";
+  checkInputs = [ which libxml2.bin python3 ];
+  preCheck = ''
+    patchShebangs ../test/
+    mkdir ../test/tmp
+    export LD_LIBRARY_PATH="$(realpath ../build/lib)"
+  '';
+  postCheck = ''
+    (cd ../tests/ && python3 runner.py)
+  '';
+
+  # With cmake it installs lots of additional stuff.
+  postInstall = ''
+    ( cd "$out/bin"
+      mv exiv2 .exiv2
+      rm *
+      mv .exiv2 exiv2
+    )
+    rm "$out"/lib/libxmp.a
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://www.exiv2.org/;
     description = "A library and command-line utility to manage image metadata";
