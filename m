From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! fltrdr: init at 0.1.0
Date: Tue, 19 Feb 2019 12:20:47 +0000
Message-ID: <56048.patch.1d09ce351bc2@nixpkgs.nixlore.dev>
In-Reply-To: <56048@nixpkgs.nixlore.dev>
References: <56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56048/commits/1d09ce351bc21575cdf64e42bbdf63670405d930
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fltrdr/default.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
index 3176cd73c738..f1307cd2ecc1 100644
--- a/pkgs/tools/misc/fltrdr/default.nix
+++ b/pkgs/tools/misc/fltrdr/default.nix
@@ -1,21 +1,37 @@
 { stdenv
 , fetchFromGitHub
-, gcc8
+, gcc8Stdenv
 , cmake
+, gnumake
 }:
 
-stdenv.mkDerivation rec {
+gcc8Stdenv.mkDerivation rec {
   name = "fltrdr-${version}";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     repo   = "fltrdr";
     owner  = "octobanana";
     rev    = "${version}";
-    sha256 = "1qnlbw3r82hdppxprah933ycw6lddv54mb1jl6df0ikvxgqrjw3q";
+    sha256 = "1gglv7hwszk09ywjq6s169cdzr77sjklj89k5p24if24v93yffpf";
   };
 
-  buildInputs = [ gcc8 cmake ];
+  buildPhase = ''
+    BUILD_TYPE="release"
+
+    mkdir -p build/$BUILD_TYPE
+    cd build/$BUILD_TYPE
+    ${cmake}/bin/cmake ../../ -DCMAKE_BUILD_TYPE=$BUILD_TYPE
+    cat Makefile
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp fltrdr $out/bin/
+  '';
+
+  buildInput = [ cmake gnumake ];
 
   enableParallelBuilding = true;
 
