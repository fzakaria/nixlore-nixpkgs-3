From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ignition-math: 2.3.0 -> 2.6.0
Date: Sat, 10 Dec 2016 02:41:54 +0000
Message-ID: <21034.patch.6bc52926fe03@nixpkgs.nixlore.dev>
In-Reply-To: <21034@nixpkgs.nixlore.dev>
References: <21034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21034/commits/6bc52926fe0355255507f1cd534f87fc9dbffba5
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ignition-math/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ignition-math/default.nix b/pkgs/development/libraries/ignition-math/default.nix
index f71def555833..66b21b6fae6c 100644
--- a/pkgs/development/libraries/ignition-math/default.nix
+++ b/pkgs/development/libraries/ignition-math/default.nix
@@ -1,17 +1,20 @@
 { stdenv, fetchurl, cmake }:
 
 let
-  version = "2.3.0";
+  version = "2.6.0";
 in
 stdenv.mkDerivation rec {
   name = "ign-math2-${version}";
 
   src = fetchurl {
     url = "http://gazebosim.org/distributions/ign-math/releases/ignition-math2-${version}.tar.bz2";
-    sha256 = "1a2jgq6allcxg62y0r61iv4hgxkfr1whpsxy75hg7k85s7da8dpl";
+    sha256 = "1d4naq0zp704c7ckj2wwmhplxmwkvcs1jib8bklnnd09lhg9j92j";
   };
 
   buildInputs = [ cmake ];
+  preConfigure = ''
+    cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_LIBDIR=lib"
+  '';
 
   meta = with stdenv.lib; {
     homepage = http://ignitionrobotics.org/libraries/math;
