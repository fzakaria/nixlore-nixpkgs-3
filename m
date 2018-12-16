From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] added utop, proper checkPhase for infer
Date: Sun, 16 Dec 2018 21:24:01 +0000
Message-ID: <52408.patch.7c4616e41f71@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/7c4616e41f71c051f75627789cbad196f256cde0
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/infer-deps/default.nix     |  4 ++--
 .../tools/analysis/infer-deps/opam.lock       |  8 +++++++
 .../tools/analysis/infer/default.nix          | 24 +++++++++----------
 3 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/analysis/infer-deps/default.nix b/pkgs/development/tools/analysis/infer-deps/default.nix
index bbc577b71e74..1acbe26f9a25 100644
--- a/pkgs/development/tools/analysis/infer-deps/default.nix
+++ b/pkgs/development/tools/analysis/infer-deps/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  installPhase = "
+  installPhase = ''
     # make sure we can git clone stuff (opam pin add -k git)
     export GIT_SSL_NO_VERIFY=true
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     # install infer deps
     opam pin add -k git lock 'https://github.com/rgrinberg/opam-lock'
     opam lock --install < ${opamlock}
-  ";
+  '';
 
   meta = with stdenv.lib; {
     description = "Opam dependencies for infer";
diff --git a/pkgs/development/tools/analysis/infer-deps/opam.lock b/pkgs/development/tools/analysis/infer-deps/opam.lock
index f60868baf104..08ef313a5361 100644
--- a/pkgs/development/tools/analysis/infer-deps/opam.lock
+++ b/pkgs/development/tools/analysis/infer-deps/opam.lock
@@ -7,6 +7,7 @@ bin_prot = v0.11.0
 biniou = 1.2.0
 camlp4 = 4.06+1
 camlzip = 1.07
+camomile = 1.0.1
 cmdliner = 1.0.2
 conf-aclocal = 1.0.0
 conf-autoconf = 0.1
@@ -28,6 +29,10 @@ integers = 0.2.2
 jane-street-headers = v0.11.0
 javalib = 2.3.4
 jbuilder = 1.0+beta20
+lambda-term = 1.13
+lwt = 4.1.0
+lwt_log = 1.1.0
+lwt_react = 1.1.1
 menhir = 20171222
 mtime = 1.1.0
 num = 1.1
@@ -68,6 +73,7 @@ ppx_typerep_conv = v0.11.0
 ppx_variants_conv = v0.11.0
 ppxlib = 0.2.0
 re = 1.7.3
+react = 1.2.1
 result = 1.3
 sawja = 1.5.3
 sexplib = v0.11.0
@@ -78,6 +84,8 @@ sqlite3 = 4.3.2
 stdio = v0.11.0
 topkg = 0.9.1
 typerep = v0.11.0
+utop = 2.1.0
 variantslib = v0.11.0
 xmlm = 1.3.0
 yojson = 1.4.1
+zed = 1.6
diff --git a/pkgs/development/tools/analysis/infer/default.nix b/pkgs/development/tools/analysis/infer/default.nix
index 5b0f9aa78bbc..8b23bbf97c47 100644
--- a/pkgs/development/tools/analysis/infer/default.nix
+++ b/pkgs/development/tools/analysis/infer/default.nix
@@ -29,8 +29,8 @@ stdenv.mkDerivation rec {
   case_pass = ./PassingTest.java;
 
   dontUseCmakeConfigure = true;
-  dontBuild = true;
-  doCheck = false; # for now, but want to set to true later
+
+  doCheck = true;
 
   depsBuildBuild = [ git ];
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   ++ stdenv.lib.optionals withJava          [ openjdk ]
   ;
 
-  postUnpack = "
+  postUnpack = ''
     # setup opam stuff
     export OPAMROOT=${infer-deps}/opam
     export OPAM_BACKUP=${infer-deps}/opam.bak
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     chmod -R u+w $OPAMROOT
 
     eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
-  " + stdenv.lib.optionalString withC "
+  '' + stdenv.lib.optionalString withC ''
     # link facebook clang plugins and the custom clang itself (bit hacky)
     chmod u+w $src
     rm -rf $src/facebook-clang-plugins
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     ln -s ${facebook-clang}/include $src/facebook-clang-plugins/clang/include
     shasum -a 256 setup.sh src/clang-7.0.tar.xz > installed.version
     popd > /dev/null
-  ";
+  '';
 
   preConfigure = "./autogen.sh";
 
@@ -95,18 +95,16 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optionals (!withJava) [ "--disable-java-analyzers" ]
   ;
 
-  installPhase = "make install";
+  # make test works for full infer: fails to config_tests if either java or c analyzer is disabled
+  checkPhase = "make test || make config_tests";
 
-  postInstall = "
+  postInstall = ''
     # restore original opam state
+    chmod u+w $OPAM_BACKUP
     rm -rf $OPAMROOT
     mv $OPAM_BACKUP $OPAMROOT
-  ";
-
-  #checkPhase = ''
-  #  #$out/bin/infer --fail-on-issue -- javac ${case_fail}
-  #  #$out/bin/infer --fail-on-issue -- javac ${case_pass}
-  #'';
+    chmod u-w $OPAMROOT
+  '';
 
   meta = with stdenv.lib; {
     description = "A static analyzer for Java, C, C++, and Objective-C";
