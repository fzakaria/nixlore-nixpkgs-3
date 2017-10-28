From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] gperf: Don't hard-code name of ar
Date: Sat, 28 Oct 2017 00:06:51 +0000
Message-ID: <30882.patch.040fbdd90d91@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/040fbdd90d91d7c55654d3084867654d70150ea6
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gperf/3.0.x.nix   |  6 ++-
 pkgs/development/tools/misc/gperf/default.nix |  2 +
 .../tools/misc/gperf/fix-configure.patch      | 54 +++++++++++++++++++
 3 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/misc/gperf/fix-configure.patch

diff --git a/pkgs/development/tools/misc/gperf/3.0.x.nix b/pkgs/development/tools/misc/gperf/3.0.x.nix
index bfada264d50a..8c332b5a6785 100644
--- a/pkgs/development/tools/misc/gperf/3.0.x.nix
+++ b/pkgs/development/tools/misc/gperf/3.0.x.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl}:
+{stdenv, fetchurl, autoreconfHook}:
 
 stdenv.mkDerivation rec {
   name = "gperf-3.0.4";
@@ -8,6 +8,10 @@ stdenv.mkDerivation rec {
     sha256 = "0gnnm8iqcl52m8iha3sxrzrl9mcyhg7lfrhhqgdn4zj00ji14wbn";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+  autoreconfPhase = "libtoolize --install && autoreconf";
+  patches = [ ./fix-configure.patch ];
+
   meta = {
     description = "Perfect hash function generator";
 
diff --git a/pkgs/development/tools/misc/gperf/default.nix b/pkgs/development/tools/misc/gperf/default.nix
index b88a107bdbc9..836e85de3969 100644
--- a/pkgs/development/tools/misc/gperf/default.nix
+++ b/pkgs/development/tools/misc/gperf/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "1qispg6i508rq8pkajh26cznwimbnj06wq9sd85vg95v8nwld1aq";
   };
 
+  patches = [ ./fix-configure.patch ];
+
   meta = {
     description = "Perfect hash function generator";
 
diff --git a/pkgs/development/tools/misc/gperf/fix-configure.patch b/pkgs/development/tools/misc/gperf/fix-configure.patch
new file mode 100644
index 000000000000..21e20eb0592e
--- /dev/null
+++ b/pkgs/development/tools/misc/gperf/fix-configure.patch
@@ -0,0 +1,54 @@
+diff --git a/doc/configure.ac b/doc/configure.ac
+index c4279dc..49ffe06 100644
+--- a/doc/configure.ac
++++ b/doc/configure.ac
+@@ -27,7 +27,7 @@ AC_PROG_MAKE_SET
+ dnl
+ dnl           checks for programs
+ dnl
+-CL_PROG_INSTALL
++AC_PROG_INSTALL
+                       dnl sets variables INSTALL, INSTALL_DATA, INSTALL_PROGRAM
+ dnl
+ dnl           That's it.
+diff --git a/lib/Makefile.in b/lib/Makefile.in
+index b7b96ee..fd819ef 100644
+--- a/lib/Makefile.in
++++ b/lib/Makefile.in
+@@ -41,7 +41,7 @@ CXXCPP = @CXXCPP@
+ # Both C and C++ compiler
+ OBJEXT = @OBJEXT@
+ # Other
+-AR = ar
++AR = @AR@
+ AR_FLAGS = rc
+ RANLIB = @RANLIB@
+ MV = mv
+diff --git a/lib/configure.ac b/lib/configure.ac
+index b3df1cd..abc469a 100644
+--- a/lib/configure.ac
++++ b/lib/configure.ac
+@@ -35,7 +35,9 @@ AC_PROG_CXXCPP
+                       dnl sets variable CXXCPP
+ AC_PROG_RANLIB
+                       dnl sets variable RANLIB
+-CL_PROG_INSTALL
++AC_CHECK_TOOL([AR],[ar])
++                      dnl sets variable AR
++AC_PROG_INSTALL
+                       dnl sets variables INSTALL, INSTALL_DATA, INSTALL_PROGRAM
+ dnl
+ dnl           That's it.
+diff --git a/src/configure.ac b/src/configure.ac
+index 33f4983..7594015 100644
+--- a/src/configure.ac
++++ b/src/configure.ac
+@@ -34,7 +34,7 @@ AC_PROG_CXX
+                       dnl sets variable CXX
+ AC_PROG_CXXCPP
+                       dnl sets variable CXXCPP
+-CL_PROG_INSTALL
++AC_PROG_INSTALL
+                       dnl sets variables INSTALL, INSTALL_DATA, INSTALL_PROGRAM
+ dnl
+ dnl           checks for compiler characteristics
