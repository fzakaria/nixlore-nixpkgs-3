From: "hhm" <heehooman+vcs-ci@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromaprint: 1.3.2 -> 1.4.3
Date: Wed, 24 Apr 2019 02:15:10 +0000
Message-ID: <60137.patch.463906acdbb2@nixpkgs.nixlore.dev>
In-Reply-To: <60137@nixpkgs.nixlore.dev>
References: <60137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60137/commits/463906acdbb267ad314e4bee53d8efdcd09b1a66
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/chromaprint/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
index 02420735ff76..a792d81690fb 100644
--- a/pkgs/development/libraries/chromaprint/default.nix
+++ b/pkgs/development/libraries/chromaprint/default.nix
@@ -1,19 +1,21 @@
-{ stdenv, fetchurl, cmake, boost, ffmpeg }:
+{ stdenv, fetchFromGitHub, cmake, boost, ffmpeg }:
 
 stdenv.mkDerivation rec {
-  name = "chromaprint-${version}";
-  version = "1.3.2";
+  pname = "chromaprint";
+  version = "1.4.3";
 
-  src = fetchurl {
-    url = "https://bitbucket.org/acoustid/chromaprint/downloads/${name}.tar.gz";
-    sha256 = "0lln8dh33gslb9cbmd1hcv33pr6jxdwipd8m8gbsyhksiq6r1by3";
+  src = fetchFromGitHub {
+    owner = "acoustid";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "110js8gspaamqpy6wqshr6vjc55xbgiqy4bqni5jr8ljsialll26";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ boost ffmpeg ];
 
-  cmakeFlags = [ "-DBUILD_EXAMPLES=ON" ];
+  cmakeFlags = [ "-DBUILD_TOOLS=ON" ];
 
   meta = with stdenv.lib; {
     homepage = https://acoustid.org/chromaprint;
