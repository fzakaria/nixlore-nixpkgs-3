From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fixed gnulib in libpipeline and man-db
Date: Tue, 31 May 2016 21:40:53 +0000
Message-ID: <15883.patch.26a5321a177b@nixpkgs.nixlore.dev>
In-Reply-To: <15883@nixpkgs.nixlore.dev>
References: <15883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15883/commits/26a5321a177b060be7a9b35825811a8c3275f14d
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpipeline/default.nix          |  8 +++++---
 .../libraries/libpipeline/fix-on-osx.patch     | 13 -------------
 .../darwin/gnulib/program-name.patch           | 18 ++++++++++++++++++
 pkgs/tools/misc/man-db/default.nix             |  4 ++++
 4 files changed, 27 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/libraries/libpipeline/fix-on-osx.patch
 create mode 100644 pkgs/os-specific/darwin/gnulib/program-name.patch

diff --git a/pkgs/development/libraries/libpipeline/default.nix b/pkgs/development/libraries/libpipeline/default.nix
index 038556261a4c..9fb876aaa012 100644
--- a/pkgs/development/libraries/libpipeline/default.nix
+++ b/pkgs/development/libraries/libpipeline/default.nix
@@ -1,14 +1,16 @@
 { stdenv, fetchurl }:
- 
+
 stdenv.mkDerivation rec {
   name = "libpipeline-1.4.1";
-  
+
   src = fetchurl {
     url = "mirror://savannah/libpipeline/${name}.tar.gz";
     sha256 = "1vmrs4nvdsmb550bk10cankrd42ffczlibpsnafxpak306rdfins";
   };
 
-  patches = stdenv.lib.optionals stdenv.isDarwin [ ./fix-on-osx.patch ];
+  patches = stdenv.lib.optionals stdenv.isDarwin [
+    ../../../os-specific/darwin/gnulib/program-name.patch
+  ];
 
   meta = with stdenv.lib; {
     homepage = "http://libpipeline.nongnu.org";
diff --git a/pkgs/development/libraries/libpipeline/fix-on-osx.patch b/pkgs/development/libraries/libpipeline/fix-on-osx.patch
deleted file mode 100644
index c539e2dde970..000000000000
--- a/pkgs/development/libraries/libpipeline/fix-on-osx.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lib/pipeline.c b/lib/pipeline.c
-index 26478f9..1612307 100644
---- a/lib/pipeline.c
-+++ b/lib/pipeline.c
-@@ -75,6 +75,8 @@
- #   endif
- #endif
- 
-+const char* program_name = "libpipeline";
-+
- #if defined(HAVE_SETENV) && !defined(HAVE_CLEARENV)
- int clearenv (void)
- {
diff --git a/pkgs/os-specific/darwin/gnulib/program-name.patch b/pkgs/os-specific/darwin/gnulib/program-name.patch
new file mode 100644
index 000000000000..05bbcc7efde5
--- /dev/null
+++ b/pkgs/os-specific/darwin/gnulib/program-name.patch
@@ -0,0 +1,18 @@
+diff --git a/gnulib/lib/error.c b/gnulib/lib/error.c
+index 31109df..5f2282a 100644
+--- a/gnulib/lib/error.c
++++ b/gnulib/lib/error.c
+@@ -110,9 +110,13 @@ int strerror_r ();
+ #  endif
+ # endif
+ 
++# if defined __APPLE__ && defined __MACH__
++# define program_name (((char **)*_NSGetArgv())[0])
++# else
+ /* The calling program should define program_name and set it to the
+    name of the executing program.  */
+ extern char *program_name;
++# endif
+ 
+ # if HAVE_STRERROR_R || defined strerror_r
+ #  define __strerror_r strerror_r
diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 825921327e16..17f93adad14d 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -8,6 +8,10 @@ stdenv.mkDerivation rec {
     sha256 = "056a3il7agfazac12yggcg4gf412yq34k065im0cpfxbcw6xskaw";
   };
 
+  patches = stdenv.lib.optionals stdenv.isDarwin [
+    ../../../os-specific/darwin/gnulib/program-name.patch
+  ];
+
   outputs = [ "out" "doc" ];
   outputMan = "out"; # users will want `man man` to work
 
