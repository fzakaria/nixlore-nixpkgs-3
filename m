From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lobster: cosmetic changes
Date: Sun, 07 Apr 2019 18:12:07 +0000
Message-ID: <59128.patch.f60890d7b3db@nixpkgs.nixlore.dev>
In-Reply-To: <59128@nixpkgs.nixlore.dev>
References: <59128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59128/commits/f60890d7b3db06408d72a82267e61380a98595f5
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lobster/default.nix            | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/lobster/default.nix b/pkgs/development/interpreters/lobster/default.nix
index 6c1550a57c5f..04674d3f18ab 100644
--- a/pkgs/development/interpreters/lobster/default.nix
+++ b/pkgs/development/interpreters/lobster/default.nix
@@ -2,9 +2,10 @@
 , cf-private, Cocoa, AudioToolbox, OpenGL, Foundation, ForceFeedback
 }:
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "lobster-${version}";
-  version = "2019-04-07-git";
+  pname = "lobster";
+  version = "unstable-2019-04-07";
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "lobster";
@@ -12,8 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "0w9zn5xnw3y97qlfs5sakl1rbjbrwwjcjgahydp98l1a77h55ad3";
   };
   nativeBuildInputs = [ cmake ];
-  buildInputs = stdenv.lib.optionals (!stdenv.isDarwin) [ libGL libX11 libXext ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [
+  buildInputs = optionals (!stdenv.isDarwin) [ libGL libX11 libXext ]
+    ++ optionals stdenv.isDarwin [
     cf-private Cocoa AudioToolbox OpenGL Foundation ForceFeedback
     ];
   sourceRoot = "source/dev";
@@ -26,8 +27,8 @@ stdenv.mkDerivation rec {
       --replace "#ifdef __linux__" "#if defined __linux__ || defined __APPLE__ "
   '';
   cmakeFlags = [
-  "-DCMAKE_BUILD_TYPE=Release"
-  "-DVIDEO_VULKAN=OFF"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DVIDEO_VULKAN=OFF"
   ];
   installPhase = ''
     install -d $out/bin
@@ -40,8 +41,8 @@ stdenv.mkDerivation rec {
   '';
   enableParallelBuilding = true;
   meta = {
-    homepage="http://strlen.com/lobster";
+    homepage = http://strlen.com/lobster;
     description = "The Lobster programming language";
-    license = stdenv.lib.licenses.asl20 ;
+    license = licenses.asl20 ;
   };
 }
