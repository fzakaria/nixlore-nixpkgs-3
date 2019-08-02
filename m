From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdcm: Fix on darwin (missing dependencies)
Date: Fri, 02 Aug 2019 16:56:28 +0000
Message-ID: <65808.patch.749a65c8c7e3@nixpkgs.nixlore.dev>
In-Reply-To: <65808@nixpkgs.nixlore.dev>
References: <65808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65808/commits/749a65c8c7e3cc0ec324de093a496cd3ba574a18
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index fca567d683dd..36505a9adc57 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, vtk }:
+{ stdenv, fetchurl, cmake, vtk, darwin }:
 
 stdenv.mkDerivation rec {
   version = "3.0.0";
@@ -23,8 +23,11 @@ stdenv.mkDerivation rec {
   '';
 
   enableParallelBuilding = true;
-  buildInputs = [ cmake vtk ];
-  propagatedBuildInputs = [ ];
+  buildInputs = [
+    cmake vtk
+  ] ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    ApplicationServices Cocoa
+  ]);
 
   meta = with stdenv.lib; {
     description = "The grassroots cross-platform DICOM implementation";
