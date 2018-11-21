From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] treewide: avoid setting checkPhase when unnecessary
Date: Wed, 21 Nov 2018 04:24:23 +0000
Message-ID: <50867.patch.c69cf191a8e2@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867/commits/c69cf191a8e29e4135eebf517902d867379fc94b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default checkPhase can work in many places. This puts them in place.
---
 pkgs/applications/misc/keepassx/community.nix         |  5 +++--
 pkgs/applications/science/logic/prover9/default.nix   |  3 ++-
 pkgs/development/compilers/nasm/default.nix           |  5 +----
 pkgs/development/libraries/crypto++/default.nix       |  5 ++++-
 pkgs/development/libraries/hotpatch/default.nix       |  5 +++--
 pkgs/development/libraries/libtins/default.nix        |  7 +++++--
 pkgs/development/libraries/lmdb/default.nix           |  2 +-
 pkgs/development/libraries/medfile/default.nix        |  2 +-
 .../libraries/science/math/ecos/default.nix           |  8 +++-----
 pkgs/development/ocaml-modules/faillib/default.nix    |  4 ++--
 pkgs/development/python-modules/habanero/default.nix  |  2 +-
 .../python-modules/pytest-catchlog/default.nix        |  2 +-
 pkgs/development/tools/casperjs/default.nix           |  4 ++--
 pkgs/development/tools/misc/pmccabe/default.nix       |  3 +--
 pkgs/development/tools/misc/sloccount/default.nix     |  6 +++++-
 pkgs/development/tools/pyre/default.nix               |  4 ++--
 pkgs/servers/udpt/default.nix                         |  9 +--------
 pkgs/tools/backup/bdsync/default.nix                  |  4 +---
 pkgs/tools/filesystems/nixpart/0.4/pyparted.nix       |  9 +++------
 pkgs/tools/misc/papis/default.nix                     |  6 +++---
 pkgs/tools/networking/swec/default.nix                |  6 ++----
 pkgs/tools/security/notary/default.nix                | 11 ++++-------
 pkgs/tools/typesetting/multimarkdown/default.nix      |  5 +++--
 23 files changed, 54 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index b6258491a8c3..5bd6b32dce71 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -65,9 +65,10 @@ stdenv.mkDerivation rec {
   ++ (optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
 
   doCheck = true;
-  checkPhase = ''
+  checkTarget = "test";
+  preCheck = ''
     export LC_ALL="en_US.UTF-8"
-    make test ARGS+="-E testgui --output-on-failure"
+    checkFlagsArray+=(ARGS+="-E testgui --output-on-failure")
   '';
 
   nativeBuildInputs = [ cmake makeWrapper qttools ];
diff --git a/pkgs/applications/science/logic/prover9/default.nix b/pkgs/applications/science/logic/prover9/default.nix
index f96532b7038b..df6522368cc9 100644
--- a/pkgs/applications/science/logic/prover9/default.nix
+++ b/pkgs/applications/science/logic/prover9/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation {
 
   buildFlags = "all";
 
-  checkPhase = "make test1";
+  checkTarget = "test1";
+  doCheck = true;
 
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/development/compilers/nasm/default.nix b/pkgs/development/compilers/nasm/default.nix
index b95f6e5ee95f..f4508761a913 100644
--- a/pkgs/development/compilers/nasm/default.nix
+++ b/pkgs/development/compilers/nasm/default.nix
@@ -12,10 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl ];
 
   doCheck = true;
-
-  checkPhase = ''
-    make golden && make test
-  '';
+  checkTarget = "golden test";
 
   meta = with stdenv.lib; {
     homepage = https://www.nasm.us/;
diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
index cbd3e4054159..3eff83d856c2 100644
--- a/pkgs/development/libraries/crypto++/default.nix
+++ b/pkgs/development/libraries/crypto++/default.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation rec {
   installFlags = [ "LDCONF=true" ];
 
   doCheck = true;
-  checkPhase = "LD_LIBRARY_PATH=`pwd` make test";
+  checkTarget = "test";
+  preCheck = ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD
+  '';
 
   # prefer -fPIC and .so to .a; cryptotest.exe seems superfluous
   postInstall = ''
diff --git a/pkgs/development/libraries/hotpatch/default.nix b/pkgs/development/libraries/hotpatch/default.nix
index df3581cc8095..4fd88554bd6c 100644
--- a/pkgs/development/libraries/hotpatch/default.nix
+++ b/pkgs/development/libraries/hotpatch/default.nix
@@ -23,8 +23,9 @@ stdenv.mkDerivation rec {
       --replace \"/lib32/ld-linux.so.2 \""$(cat $NIX_CC/nix-support/dynamic-linker)"
   '';
 
-  checkPhase = ''
-    LD_LIBRARY_PATH=$(pwd)/src make test
+  checkTarget = "test";
+  preCheck = ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/src
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/libtins/default.nix b/pkgs/development/libraries/libtins/default.nix
index 1af7548ac962..e5fc119853df 100644
--- a/pkgs/development/libraries/libtins/default.nix
+++ b/pkgs/development/libraries/libtins/default.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation rec {
   name = "libtins-${version}";
   version = "4.0";
-  
+
   src = fetchFromGitHub {
     owner = "mfontanini";
     repo = "libtins";
@@ -31,7 +31,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
   doCheck = true;
-  checkPhase = "make tests && LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib make test";
+  checkTarget = "tests test";
+  preCheck = ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib
+  '';
 
   meta = with stdenv.lib; {
     description = "High-level, multiplatform C++ network packet sniffing and crafting library";
diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
index 0bb3a67d9502..a01aa2d7d4ec 100644
--- a/pkgs/development/libraries/lmdb/default.nix
+++ b/pkgs/development/libraries/lmdb/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/liblmdb.so";
 
   doCheck = true;
-  checkPhase = "make test";
+  checkTarget = "test";
 
   postInstall = ''
     moveToOutput bin "$bin"
diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
index 5a29a9219fb8..ed387c4226c0 100644
--- a/pkgs/development/libraries/medfile/default.nix
+++ b/pkgs/development/libraries/medfile/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake hdf5 ];
 
-  checkPhase = "make test";
+  checkTarget = "test";
 
   postInstall = "rm -r $out/bin/testc";
 
diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
index 645a865eb955..e360be45c2d5 100644
--- a/pkgs/development/libraries/science/math/ecos/default.nix
+++ b/pkgs/development/libraries/science/math/ecos/default.nix
@@ -11,13 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "11v958j66wq30gxpjpkgl7n3rvla845lygz8fl39pgf1vk9sdyc7";
   };
 
-  buildPhase = ''
-    make all shared
-  '';
+  buildFlags = "all shared";
 
   doCheck = true;
-  checkPhase = ''
-    make test
+  checkTarget = "test";
+  postCheck = ''
     ./runecos
   '';
 
diff --git a/pkgs/development/ocaml-modules/faillib/default.nix b/pkgs/development/ocaml-modules/faillib/default.nix
index 9b80433b6d19..5d4f68976733 100644
--- a/pkgs/development/ocaml-modules/faillib/default.nix
+++ b/pkgs/development/ocaml-modules/faillib/default.nix
@@ -11,13 +11,13 @@ buildOcaml rec {
 
   src = fetchurl {
     url = "https://github.com/janestreet/faillib/archive/${version}.tar.gz";
-    sha256 = "12dvaxkmgf7yzzvbadcyk1n17llgh6p8qr33867d21npaljy7l9v"; 
+    sha256 = "12dvaxkmgf7yzzvbadcyk1n17llgh6p8qr33867d21npaljy7l9v";
   };
 
   propagatedBuildInputs = [ camlp4 herelib ];
 
   doCheck = true;
-  checkPhase = "make test";
+  checkTarget = "test";
 
   meta = with stdenv.lib; {
     homepage = https://ocaml.janestreet.com/;
diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
index 09d82d74f2b1..b0c4e2ad0426 100644
--- a/pkgs/development/python-modules/habanero/default.nix
+++ b/pkgs/development/python-modules/habanero/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ requests ];
 
   checkInputs = [ nose vcrpy ];
-  checkPhase = "make test";
+  checkTarget = "test";
 
   meta = {
     description = "Python interface to Library Genesis";
diff --git a/pkgs/development/python-modules/pytest-catchlog/default.nix b/pkgs/development/python-modules/pytest-catchlog/default.nix
index fb020ba471fc..5c842bf9ced9 100644
--- a/pkgs/development/python-modules/pytest-catchlog/default.nix
+++ b/pkgs/development/python-modules/pytest-catchlog/default.nix
@@ -11,10 +11,10 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ pytest unzip ];
-  checkPhase = "make test";
 
   # Requires pytest < 3.1
   doCheck = false;
+  checkTarget = "test";
 
   meta = with stdenv.lib; {
     license = licenses.mit;
diff --git a/pkgs/development/tools/casperjs/default.nix b/pkgs/development/tools/casperjs/default.nix
index e07b3cd9db74..b34aea74ac45 100644
--- a/pkgs/development/tools/casperjs/default.nix
+++ b/pkgs/development/tools/casperjs/default.nix
@@ -23,10 +23,10 @@ in stdenv.mkDerivation rec {
   dontBuild = true;
 
   doCheck = true;
-  checkPhase = ''
+  preCheck = ''
     export FONTCONFIG_FILE=${fontsConf}
-    make test
   '';
+  checkTarget = "test";
 
   installPhase = ''
     cp -r . $out
diff --git a/pkgs/development/tools/misc/pmccabe/default.nix b/pkgs/development/tools/misc/pmccabe/default.nix
index fbb21a8b7c65..be591eebb1ff 100644
--- a/pkgs/development/tools/misc/pmccabe/default.nix
+++ b/pkgs/development/tools/misc/pmccabe/default.nix
@@ -21,8 +21,7 @@ stdenv.mkDerivation rec {
       -e "s,^all:.*$,all: \$(PROGS),"
     '';
 
-  checkPhase = "make test";
-
+  checkTarget = "test";
   doCheck = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/misc/sloccount/default.nix b/pkgs/development/tools/misc/sloccount/default.nix
index 28500ee08eee..7c5135d11784 100644
--- a/pkgs/development/tools/misc/sloccount/default.nix
+++ b/pkgs/development/tools/misc/sloccount/default.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out) CC=cc";
 
   doCheck = true;
-  checkPhase = ''HOME="$TMPDIR" PATH="$PWD:$PATH" make test'';
+  checkTarget = "test";
+  preCheck = ''
+    export HOME=$TMPDIR
+    export PATH=$PWD:$PATH
+  '';
 
   preInstall = ''
     mkdir -p "$out/bin"
diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
index 382e733cb98b..b0b894a9d0cc 100644
--- a/pkgs/development/tools/pyre/default.nix
+++ b/pkgs/development/tools/pyre/default.nix
@@ -61,8 +61,8 @@ let
     make release
   '';
 
-  checkPhase = ''
-    make test
+  checkTarget = "test";
+  postCheck = ''
     # ./scripts/run-python-tests.sh # TODO: once typeshed and python bits are added
   '';
 
diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
index 9e9816c941d9..55b9d076a586 100644
--- a/pkgs/servers/udpt/default.nix
+++ b/pkgs/servers/udpt/default.nix
@@ -16,16 +16,9 @@ stdenv.mkDerivation rec {
     sha256 = "187dw96mzgcmh4k9pvfpb7ckbb8d4vlikamr2x8vkpwzgjs3xd6g";
   };
 
+  checkTarget = "test";
   doCheck = true;
 
-  checkPhase = ''
-    runHook preCheck
-
-    make test
-
-    runHook postCheck
-  '';
-
   buildInputs = [ boost sqlite cmake gtest ];
 
   postPatch = ''
diff --git a/pkgs/tools/backup/bdsync/default.nix b/pkgs/tools/backup/bdsync/default.nix
index 2fd67765aaf3..d671647bc641 100644
--- a/pkgs/tools/backup/bdsync/default.nix
+++ b/pkgs/tools/backup/bdsync/default.nix
@@ -20,10 +20,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl coreutils which ];
 
+  checkTarget = "test";
   doCheck = true;
-  checkPhase = ''
-    make test
-  '';
 
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/tools/filesystems/nixpart/0.4/pyparted.nix b/pkgs/tools/filesystems/nixpart/0.4/pyparted.nix
index fd6c5b913093..979b15450ab1 100644
--- a/pkgs/tools/filesystems/nixpart/0.4/pyparted.nix
+++ b/pkgs/tools/filesystems/nixpart/0.4/pyparted.nix
@@ -20,18 +20,15 @@ buildPythonApplication rec {
       tests/test__ped_ped.py
   '';
 
-  preConfigure = ''
-    PATH="${parted}/sbin:$PATH"
-  '';
-
   nativeBuildInputs = [ pkgconfig ];
 
   propagatedBuildInputs = [ parted ];
 
-  checkPhase = ''
+  preCheck = ''
     patchShebangs Makefile
-    make test PYTHON=${python.executable}
   '';
+  checkTarget = "test";
+  checkFlags = "PYTHON=${python.executable}";
 
   meta = {
     homepage = https://fedorahosted.org/pyparted/;
diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
index 52e704eb52e1..5bc55e7b342e 100644
--- a/pkgs/tools/misc/papis/default.nix
+++ b/pkgs/tools/misc/papis/default.nix
@@ -33,7 +33,7 @@ in python.pkgs.buildPythonApplication rec {
   checkInputs = with python.pkgs; [ pytest ];
 
   # Papis tries to create the config folder under $HOME during the tests
-  checkPhase = ''
+  preCheck = ''
     mkdir -p check-phase
     export PATH=$out/bin:$PATH
     # Still don't know why this fails
@@ -43,9 +43,9 @@ in python.pkgs.buildPythonApplication rec {
     sed -i 's/test_downloader_getter(self):/disabled_test_downloader_getter(self):/' papis/downloaders/tests/test_main.py
 
     export HOME=$(pwd)/check-phase
-    make test
-    SH=${bashInteractive}/bin/bash make test-non-pythonic
+    export SH=${bashInteractive}/bin/bash
   '';
+  checkTarget = "test test-non-pythonic";
 
   meta = {
     description = "Powerful command-line document and bibliography manager";
diff --git a/pkgs/tools/networking/swec/default.nix b/pkgs/tools/networking/swec/default.nix
index bc9c9532e4f0..ed464cbc38dc 100644
--- a/pkgs/tools/networking/swec/default.nix
+++ b/pkgs/tools/networking/swec/default.nix
@@ -21,9 +21,8 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  installPhase = ''
-    make install prefix="$out"
-
+  makeFlags = "prefix=$(out)";
+  postInstall = ''
     mkdir -p "$out/share/${name}"
     cp -v default.sdf "$out/share/${name}"
     sed -i "$out/bin/swec" -e"s|realpath(\$0)|'$out/share/${name}/swec'|g"
@@ -35,7 +34,6 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
-  checkPhase = "make test";
 
   meta = {
     homepage = https://random.zerodogg.org/swec/;
diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
index 071bfdaea005..432f16b01ce0 100644
--- a/pkgs/tools/security/notary/default.nix
+++ b/pkgs/tools/security/notary/default.nix
@@ -15,11 +15,9 @@ buildGoPackage rec {
   patches = [ ./no-git-usage.patch ];
 
   buildInputs = [ libtool ];
-  buildPhase = ''
-    runHook preBuild
+  buildFlags = "client GITCOMMIT=${gitcommit}";
+  preBuild = ''
     cd go/src/github.com/theupdateframework/notary
-    make client GITCOMMIT=${gitcommit}
-    runHook postBuild
   '';
 
   goPackagePath = "github.com/theupdateframework/notary";
@@ -31,9 +29,8 @@ buildGoPackage rec {
   '';
 
   doCheck = true;
-  checkPhase = ''
-    make test PKGS=github.com/theupdateframework/notary/cmd/notary
-  '';
+  checkTarget = "test";
+  checkFlags = "PKGS=github.com/theupdateframework/notary/cmd/notary";
 
   meta = with stdenv.lib; {
     description = "Notary is a project that allows anyone to have trust over arbitrary collections of data";
diff --git a/pkgs/tools/typesetting/multimarkdown/default.nix b/pkgs/tools/typesetting/multimarkdown/default.nix
index d7522969b4c7..6f5c7869394f 100644
--- a/pkgs/tools/typesetting/multimarkdown/default.nix
+++ b/pkgs/tools/typesetting/multimarkdown/default.nix
@@ -16,8 +16,9 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ stdenv ];
-  checkPhase = "make test-all";
-  installPhase = "make pkg-install prefix='' DESTDIR=$out; make pkg-install-scripts prefix='' DESTDIR=$out";
+  checkTarget = "test-all";
+  installTargets = "pkg-install pkg-install-scripts";
+  makeFlags = "prefix= DESTDIR=$(out)";
 
   meta = with stdenv.lib; {
     description = "A derivative of Markdown that adds new syntax features";
