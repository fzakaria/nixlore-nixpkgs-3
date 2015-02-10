From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] New flag for compiling libyaml-cpp as PIC.
Date: Tue, 10 Feb 2015 16:12:53 +0000
Message-ID: <6285.patch.eda4cb1645c5@nixpkgs.nixlore.dev>
In-Reply-To: <6285@nixpkgs.nixlore.dev>
References: <6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6285/commits/eda4cb1645c55b2e8ae4b1a94e80380d2fb3d845
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libyaml-cpp/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libyaml-cpp/default.nix b/pkgs/development/libraries/libyaml-cpp/default.nix
index 1ba31a7a6d52..ca58d35b6273 100644
--- a/pkgs/development/libraries/libyaml-cpp/default.nix
+++ b/pkgs/development/libraries/libyaml-cpp/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, cmake, boost }:
+{ stdenv, fetchurl, cmake, boost, makePIC ? false }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation ({
   name = "libyaml-cpp-0.5.1";
 
   src = fetchurl {
@@ -17,4 +17,6 @@ stdenv.mkDerivation {
     platforms = platforms.unix;
     maintainers = with maintainers; [ wkennington ];
   };
-}
+} // (if makePIC then {
+  cmakeFlags = [ "-DCMAKE_C_FLAGS=-fPIC" "-DCMAKE_CXX_FLAGS=-fPIC" ];
+} else {}))
