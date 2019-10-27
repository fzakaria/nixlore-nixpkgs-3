From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] treewide: cleanup prefixKey logic
Date: Sun, 27 Oct 2019 10:49:27 +0000
Message-ID: <72074.patch.c3a54ba969eb@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/c3a54ba969eb8911836059b5136de6d84e2a795c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/coq/default.nix           | 3 ++-
 pkgs/development/compilers/ocaml/4.01.0.nix               | 2 ++
 pkgs/development/compilers/ocaml/4.02.nix                 | 2 ++
 pkgs/development/compilers/ocaml/4.05.nix                 | 2 ++
 pkgs/development/compilers/ocaml/4.06.nix                 | 2 ++
 pkgs/development/compilers/ocaml/4.07.nix                 | 2 ++
 pkgs/development/compilers/ocaml/ber-metaocaml.nix        | 3 ++-
 pkgs/development/compilers/ocaml/generic.nix              | 1 -
 pkgs/development/libraries/liblastfm/default.nix          | 1 -
 pkgs/development/libraries/qt-4.x/4.8/default.nix         | 3 ++-
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 2 --
 pkgs/development/ocaml-modules/apron/default.nix          | 2 +-
 pkgs/development/ocaml-modules/cil/default.nix            | 1 -
 pkgs/development/ocaml-modules/elina/default.nix          | 3 ++-
 pkgs/development/ocaml-modules/lwt/legacy.nix             | 1 -
 pkgs/development/ocaml-modules/mlgmpidl/default.nix       | 7 ++++---
 pkgs/development/ocaml-modules/psmt2-frontend/default.nix | 2 --
 pkgs/development/tools/analysis/eresi/default.nix         | 3 +--
 pkgs/development/tools/ocaml/camlp5/default.nix           | 2 +-
 pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix        | 5 -----
 pkgs/stdenv/generic/setup.sh                              | 6 +++++-
 pkgs/tools/misc/rmlint/default.nix                        | 2 --
 22 files changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 85c5d23ffcad..b4416ad1c907 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -141,7 +141,8 @@ self = stdenv.mkDerivation {
     )
   '';
 
-  prefixKey = "-prefix ";
+  prefixKey = "-prefix";
+  prefixAsSeperateFlag = true;
 
   buildFlags = [ "revision" "coq" "coqide" "bin/votour" ];
 
diff --git a/pkgs/development/compilers/ocaml/4.01.0.nix b/pkgs/development/compilers/ocaml/4.01.0.nix
index 6362f360f7da..12694c485941 100644
--- a/pkgs/development/compilers/ocaml/4.01.0.nix
+++ b/pkgs/development/compilers/ocaml/4.01.0.nix
@@ -4,4 +4,6 @@ import ./generic.nix {
   patch_version = "0";
   patches = [ ./fix-clang-build-on-osx.diff ];
   sha256 = "03d7ida94s1gpr3gadf4jyhmh5rrszd5s4m4z59daaib25rvfyv7";
+
+  prefixAsSeperateFlag = true;
 }
diff --git a/pkgs/development/compilers/ocaml/4.02.nix b/pkgs/development/compilers/ocaml/4.02.nix
index 4773f9f74a5a..0c7e58e3a558 100644
--- a/pkgs/development/compilers/ocaml/4.02.nix
+++ b/pkgs/development/compilers/ocaml/4.02.nix
@@ -4,4 +4,6 @@ import ./generic.nix {
   patch_version = "3";
   patches = [ ./ocamlbuild.patch ];
   sha256 = "1qwwvy8nzd87hk8rd9sm667nppakiapnx4ypdwcrlnav2dz6kil3";
+
+  prefixAsSeperateFlag = true;
 }
diff --git a/pkgs/development/compilers/ocaml/4.05.nix b/pkgs/development/compilers/ocaml/4.05.nix
index a63b06a9f628..58ef2f3bcd43 100644
--- a/pkgs/development/compilers/ocaml/4.05.nix
+++ b/pkgs/development/compilers/ocaml/4.05.nix
@@ -6,4 +6,6 @@ import ./generic.nix {
 
   # If the executable is stipped it does not work
   dontStrip = true;
+
+  prefixAsSeperateFlag = true;
 }
diff --git a/pkgs/development/compilers/ocaml/4.06.nix b/pkgs/development/compilers/ocaml/4.06.nix
index b54b8a6288fe..96ec9ff9e362 100644
--- a/pkgs/development/compilers/ocaml/4.06.nix
+++ b/pkgs/development/compilers/ocaml/4.06.nix
@@ -6,4 +6,6 @@ import ./generic.nix {
 
   # If the executable is stipped it does not work
   dontStrip = true;
+
+  prefixAsSeperateFlag = true;
 }
diff --git a/pkgs/development/compilers/ocaml/4.07.nix b/pkgs/development/compilers/ocaml/4.07.nix
index c1952f30ba68..dc967d58ef1c 100644
--- a/pkgs/development/compilers/ocaml/4.07.nix
+++ b/pkgs/development/compilers/ocaml/4.07.nix
@@ -6,4 +6,6 @@ import ./generic.nix {
 
   # If the executable is stripped it does not work
   dontStrip = true;
+
+  prefixAsSeperateFlag = true;
 }
diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml.nix b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
index bbaee3584902..4c5f78c0b741 100644
--- a/pkgs/development/compilers/ocaml/ber-metaocaml.nix
+++ b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
@@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
   x11lib = "${x11env}/lib";
   x11inc = "${x11env}/include";
 
-  prefixKey = "-prefix ";
+  prefixAsSeperateFlag = true;
+
   configureFlags = optionals useX11
     [ "-x11lib" x11lib
       "-x11include" x11inc
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 12369ebcc6f1..36c5efdcb32c 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation (args // {
     inherit sha256;
   };
 
-  prefixKey = "-prefix ";
   configureFlags =
     let flags = new: old:
       if stdenv.lib.versionAtLeast version "4.08"
diff --git a/pkgs/development/libraries/liblastfm/default.nix b/pkgs/development/libraries/liblastfm/default.nix
index ff1a39fc2049..53dd21ce87c4 100644
--- a/pkgs/development/libraries/liblastfm/default.nix
+++ b/pkgs/development/libraries/liblastfm/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
     sha256 = "1j34xc30vg7sfszm2jx9mlz9hy7p1l929fka9wnfcpbib8gfi43x";
   };
 
-  prefixKey = "--prefix ";
   propagatedBuildInputs = [ qt4 libsamplerate fftwSinglePrec ];
   nativeBuildInputs = [ pkgconfig which cmake ];
   buildInputs = stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.SystemConfiguration;
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index e28de9a5189d..a880a78cb250 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -149,7 +149,8 @@ stdenv.mkDerivation rec {
       mkspecs/win32-g++/qmake.conf
   '';
 
-  prefixKey = "-prefix ";
+  prefixKey = "-prefix";
+  prefixAsSeperateFlag = true;
 
   configurePlatforms = [];
   configureFlags = let
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 10979e834d94..d5c0340f8be7 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -207,8 +207,6 @@ stdenv.mkDerivation {
        ]
     ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
 
-  prefixKey = "-prefix ";
-
   # PostgreSQL autodetection fails sporadically because Qt omits the "-lpq" flag
   # if dependency paths contain the string "pq", which can occur in the hash.
   # To prevent these failures, we need to override PostgreSQL detection.
diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
index b462e10979aa..4caf0e6416e1 100644
--- a/pkgs/development/ocaml-modules/apron/default.nix
+++ b/pkgs/development/ocaml-modules/apron/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ perl gmp mpfr ppl ocaml findlib camlidl ];
   propagatedBuildInputs = [ mlgmpidl ];
 
-  prefixKey = "-prefix ";
+  prefixAsSeperateFlag = true;
   preBuild = "mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs";
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/cil/default.nix b/pkgs/development/ocaml-modules/cil/default.nix
index 5fbb141b6cce..1ef2775c94f0 100644
--- a/pkgs/development/ocaml-modules/cil/default.nix
+++ b/pkgs/development/ocaml-modules/cil/default.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation {
     substituteInPlace Makefile.in --replace 'MACHDEPCC=gcc' 'MACHDEPCC=$(CC)'
     export FORCE_PERL_PREFIX=1
   '';
-  prefixKey = "-prefix=";
 
   meta = with stdenv.lib; {
     homepage = http://kerneis.github.io/cil/;
diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index b41743f542d8..bdc700c654a1 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -12,7 +12,6 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ apron camlidl gmp mpfr ];
 
-  prefixKey = "--prefix ";
   configureFlags = [
     "--use-apron"
     "--use-opam"
@@ -21,6 +20,8 @@ stdenv.mkDerivation rec {
   ++ stdenv.lib.optional stdenv.isDarwin "--absolute-dylibs"
   ;
 
+  prefixAsSeperateFlag = true;
+
   createFindlibDestdir = true;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/lwt/legacy.nix b/pkgs/development/ocaml-modules/lwt/legacy.nix
index c540124d1049..a34ac8151af7 100644
--- a/pkgs/development/ocaml-modules/lwt/legacy.nix
+++ b/pkgs/development/ocaml-modules/lwt/legacy.nix
@@ -36,7 +36,6 @@ buildOcaml {
   ++ [ libev ];
 
   configureScript = "ocaml setup.ml -configure";
-  prefixKey = "--prefix ";
   configureFlags =
   optionals [ "--enable-glib" "--enable-ssl" "--enable-react" ]
   ++ [ "--enable-camlp4" ]
diff --git a/pkgs/development/ocaml-modules/mlgmpidl/default.nix b/pkgs/development/ocaml-modules/mlgmpidl/default.nix
index 674d9ec64120..64270f7af5b0 100644
--- a/pkgs/development/ocaml-modules/mlgmpidl/default.nix
+++ b/pkgs/development/ocaml-modules/mlgmpidl/default.nix
@@ -12,10 +12,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl gmp mpfr ocaml findlib camlidl ];
 
-  prefixKey = "-prefix ";
+  prefixAsSeperateFlag = true;
+
   configureFlags = [
-    "--gmp-prefix ${gmp.dev}"
-    "--mpfr-prefix ${mpfr.dev}"
+    "--gmp-prefix" gmp.dev
+    "--mpfr-prefix" mpfr.dev
   ];
 
   postConfigure = ''
diff --git a/pkgs/development/ocaml-modules/psmt2-frontend/default.nix b/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
index 485620514e45..f5fcfa250469 100644
--- a/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
+++ b/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
     sha256 = "097zmbrx4gp2gnrxdmsm9lkkp5450gwi0blpxqy3833m6k5brx3n";
   };
 
-  prefixKey = "-prefix ";
-
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ocaml findlib menhir ];
 
diff --git a/pkgs/development/tools/analysis/eresi/default.nix b/pkgs/development/tools/analysis/eresi/default.nix
index b84eeae15dca..a991cddad447 100644
--- a/pkgs/development/tools/analysis/eresi/default.nix
+++ b/pkgs/development/tools/analysis/eresi/default.nix
@@ -47,12 +47,11 @@ stdenv.mkDerivation rec {
   # The configure script is not generated by autoconf but is hand-rolled, so it
   # has --enable-static but no --disabled-static and also doesn't support the
   # equals sign in --prefix.
-  prefixKey = "--prefix ";
+  prefixAsSeperateFlag = true;
   dontDisableStatic = true;
 
   nativeBuildInputs = [ which ];
   buildInputs = [ openssl readline ];
-  enableParallelBuilding = true;
 
   installTargets = lib.singleton "install"
                 ++ lib.optional stdenv.is64bit "install64";
diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index e0bd0e4ac676..b54466647005 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml ];
 
-  prefixKey = "-prefix ";
+  prefixAsSeperateFlag = true;
 
   preConfigure = "configureFlagsArray=(--strict" +
                   " --libdir $out/lib/ocaml/${ocaml.version}/site-lib)";
diff --git a/pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix b/pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix
index 6a3c0c20d85f..c171df626587 100644
--- a/pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix
+++ b/pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix
@@ -28,11 +28,6 @@ stdenv.mkDerivation {
     make PREFIX=$out all
     make PREFIX=$out install
   '';
-#  prefixKey = "-prefix ";
-#
-#  configureFlags = if transitional then "--transitional" else "--strict";
-#
-#  buildFlags = [ "world.opt" ];		
 
   meta = {
     description = "Omake build system";
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 744dd7c008bb..e21698c2971e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -963,7 +963,11 @@ configurePhase() {
     fi
 
     if [[ -z "${dontAddPrefix:-}" && -n "$prefix" ]]; then
-        configureFlags=("${prefixKey:---prefix=}$prefix" "${configureFlags[@]}")
+        if [[ -z "${prefixAsSeperateFlag:-}" ]]; then
+            configureFlags=("${prefixKey:---prefix=}$prefix" "${configureFlags[@]}")
+        else
+            configureFlags=("${prefixKey:---prefix}" "$prefix" "${configureFlags[@]}")
+        fi
     fi
 
     # Add --disable-dependency-tracking to speed up some builds.
diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index 408660bf3d9a..b4d50a7f9ca5 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
     glib json-glib libelf utillinux
   ];
 
-  prefixKey = "--prefix=";
-
   meta = {
     description = "Extremely fast tool to remove duplicates and other lint from your filesystem";
     homepage = https://rmlint.readthedocs.org;
