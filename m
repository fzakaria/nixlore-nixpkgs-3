From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj: 5.2.0 -> 6.1.1
Date: Tue, 09 Jul 2019 11:26:53 +0000
Message-ID: <64497.patch.7b4b056548c3@nixpkgs.nixlore.dev>
In-Reply-To: <64497@nixpkgs.nixlore.dev>
References: <64497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64497/commits/7b4b056548c36a758de60c0b07d0d08522b8b4cd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://proj.org/download.html
---
 pkgs/development/libraries/proj/default.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 8fb4515e70da..6336546fe5c0 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -1,13 +1,21 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, cmake, sqlite }:
 
-stdenv.mkDerivation {
-  name = "proj-5.2.0";
+stdenv.mkDerivation rec {
+  pname = "proj";
+  version = "6.1.1";
 
   src = fetchurl {
-    url = https://download.osgeo.org/proj/proj-5.2.0.tar.gz;
-    sha256 = "0q3ydh2j8qhwlxmnac72pg69rw2znbi5b6k5wama8qmwzycr94gg";
+    url = "https://download.osgeo.org/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0gsh5ng3cvz5qhd42r8j02bgs51v7xzvinryqljdgd9818va5w2w";
   };
 
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ sqlite ];
+
+  # Avoid attempts to fetch and build gtest for its own use:
+  # (I couldn't seem to convince it to use a provided version instead)
+  cmakeFlags = [ "-DPROJ_TESTS=OFF" ];
+
   doCheck = stdenv.is64bit;
 
   meta = with stdenv.lib; {
