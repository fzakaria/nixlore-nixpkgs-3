From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ! fixup style
Date: Fri, 14 Feb 2020 22:45:17 +0000
Message-ID: <80143.patch.64a00c02d10c@nixpkgs.nixlore.dev>
In-Reply-To: <80143@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143/commits/64a00c02d10c3e2fda9327fe39f17078764a3178
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogdf/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
index 20b6a43158cc..2707b5fd3bb8 100644
--- a/pkgs/development/libraries/ogdf/default.nix
+++ b/pkgs/development/libraries/ogdf/default.nix
@@ -3,6 +3,7 @@
 stdenv.mkDerivation rec {
   pname = "ogdf";
   version = "2020.02";
+
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
@@ -10,16 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
   };
 
+  nativeBuildInputs = [ cmake doxygen ];
+
+  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-fPIC" ];
+
   # Without disabling hardening for format, the build fails with
   # the following error.
   #> /build/source/src/coin/CoinUtils/CoinMessageHandler.cpp:766:35: error: format not a string literal and no format arguments [-Werror=format-security]
   #> 766 |      sprintf(messageOut_,format_+2);
-
   hardeningDisable = [ "format" ];
 
-  nativeBuildInputs = [ cmake doxygen ];
-  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-fPIC" ];
-
   meta = with stdenv.lib; {
     description = "Open Graph Drawing Framework/Open Graph algorithms and Data structure Framework";
     homepage = "http://www.ogdf.net";
@@ -39,5 +40,4 @@ stdenv.mkDerivation rec {
       University of Cologne, University of Konstanz, and TU Ilmenau.
     '';
    };
-
 }
