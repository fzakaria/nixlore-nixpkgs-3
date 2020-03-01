From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercury: 14.01.1 -> 20.01, subsumes #78737, fixes #74142
Date: Sun, 01 Mar 2020 16:26:09 +0000
Message-ID: <81445.patch.ebf1bb8e04a1@nixpkgs.nixlore.dev>
In-Reply-To: <81445@nixpkgs.nixlore.dev>
References: <81445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81445/commits/ebf1bb8e04a14d589bb3be0e5b85a265d8c17bc0
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/mercury/default.nix | 41 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  5 ++-
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
index 0327e0dc2155..89e2eeff0f9c 100644
--- a/pkgs/development/compilers/mercury/default.nix
+++ b/pkgs/development/compilers/mercury/default.nix
@@ -1,17 +1,22 @@
-{ stdenv, fetchurl, gcc, flex, bison, texinfo, jdk, erlang, makeWrapper
-, readline }:
+{ stdenv, lib, fetchurl, flex, bison, texinfo, makeWrapper, readline
+, enableErlang ? false, erlang
+, enableJava ? false, jdk
+, CoreFoundation
+}:
 
 stdenv.mkDerivation rec {
   pname = "mercury";
-  version = "14.01.1";
+  version = "20.01";
 
   src = fetchurl {
     url    = "https://dl.mercurylang.org/release/mercury-srcdist-${version}.tar.gz";
-    sha256 = "12z8qi3da8q50mcsjsy5bnr4ia6ny5lkxvzy01a3c9blgbgcpxwq";
+    sha256 = "0m1mkr5zh0wc1fnlz8r3sqrb1vpqqy71ggxi4vmd546fiyzn5m64";
   };
 
-  buildInputs = [ gcc flex bison texinfo jdk erlang makeWrapper
-                  readline ];
+  buildInputs = [ flex bison texinfo makeWrapper readline stdenv.cc ]
+    ++ lib.optional stdenv.isDarwin CoreFoundation
+    ++ lib.optional enableErlang erlang
+    ++ lib.optional enableJava jdk;
 
   patchPhase = ''
     # Fix calls to programs in /bin
@@ -23,22 +28,26 @@ stdenv.mkDerivation rec {
   '';
 
   preConfigure = ''
-    mkdir -p $out/lib/mercury/cgi-bin ;
-    configureFlags="--enable-deep-profiler=$out/lib/mercury/cgi-bin";
+    mkdir -p $out/lib/mercury/cgi-bin
+    configureFlags+=--enable-deep-profiler=$out/lib/mercury/cgi-bin
   '';
+  configureFlags = []
+    ++ lib.optional enableJava "--enable-java-grade"
+    ++ lib.optional enableErlang "--enable-erlang-grade";
 
   preBuild = ''
     # Mercury buildsystem does not take -jN directly.
     makeFlags="PARALLEL=-j$NIX_BUILD_CORES" ;
   '';
 
-  postInstall = ''
+  postFixup = ''
     # Wrap with compilers for the different targets.
-    for e in $(ls $out/bin) ; do
-      wrapProgram $out/bin/$e \
-        --prefix PATH ":" "${gcc}/bin" \
-        --prefix PATH ":" "${jdk}/bin" \
-        --prefix PATH ":" "${erlang}/bin"
+    for e in $out/bin/* ; do
+      wrapProgram $e --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
+  ''
+  + lib.optionalString enableJava ''--prefix PATH : ${lib.makeBinPath [ jdk ]} ''
+  + lib.optionalString enableErlang ''--prefix PATH : ${lib.makeBinPath [erlang]} ''
+  + ''
     done
   '';
 
@@ -55,8 +64,8 @@ stdenv.mkDerivation rec {
       trade-offs.
     '';
     homepage    = "http://mercurylang.org";
-    license     = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+    license     = lib.licenses.gpl2;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 404953a78294..fb95de264c5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8679,7 +8679,10 @@ in
 
   manticore = callPackage ../development/compilers/manticore { };
 
-  mercury = callPackage ../development/compilers/mercury { };
+  mercury = callPackage ../development/compilers/mercury {
+    stdenv = gccStdenv;
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation;
+  };
 
   microscheme = callPackage ../development/compilers/microscheme { };
 
