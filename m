From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fltrdr: init at 0.1.0
Date: Tue, 19 Feb 2019 12:20:48 +0000
Message-ID: <56048.patch.7d04b1ac127c@nixpkgs.nixlore.dev>
In-Reply-To: <56048@nixpkgs.nixlore.dev>
References: <56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56048/commits/7d04b1ac127c8024a957a379dee97e831c54b16c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fltrdr/default.nix | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
index f1307cd2ecc1..3d99a0e27e3e 100644
--- a/pkgs/tools/misc/fltrdr/default.nix
+++ b/pkgs/tools/misc/fltrdr/default.nix
@@ -1,11 +1,9 @@
 { stdenv
 , fetchFromGitHub
-, gcc8Stdenv
 , cmake
-, gnumake
 }:
 
-gcc8Stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "fltrdr-${version}";
   version = "0.1.1";
 
@@ -16,22 +14,7 @@ gcc8Stdenv.mkDerivation rec {
     sha256 = "1gglv7hwszk09ywjq6s169cdzr77sjklj89k5p24if24v93yffpf";
   };
 
-  buildPhase = ''
-    BUILD_TYPE="release"
-
-    mkdir -p build/$BUILD_TYPE
-    cd build/$BUILD_TYPE
-    ${cmake}/bin/cmake ../../ -DCMAKE_BUILD_TYPE=$BUILD_TYPE
-    cat Makefile
-    make
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp fltrdr $out/bin/
-  '';
-
-  buildInput = [ cmake gnumake ];
+  nativeBuildInputs = [ cmake ];
 
   enableParallelBuilding = true;
 
@@ -51,7 +34,7 @@ gcc8Stdenv.mkDerivation rec {
 
     platforms   = platforms.linux; # can only test linux
     license     = licenses.mit;
-    maintainers = [ stdenv.maintainers.matthiasbeyer ];
+    maintainers = [ maintainers.matthiasbeyer ];
   };
 }
 
