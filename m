From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openmodelica: upgrade to 1.13.0
Date: Sun, 20 Jan 2019 19:29:21 +0000
Message-ID: <54383.patch.e378ccf3d16e@nixpkgs.nixlore.dev>
In-Reply-To: <54383@nixpkgs.nixlore.dev>
References: <54383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54383/commits/e378ccf3d16ebdba697c5ca6a7eca5b8db79151a
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmodelica/default.nix     | 39 +++++++++++--------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/misc/openmodelica/default.nix b/pkgs/applications/science/misc/openmodelica/default.nix
index 9e9a10a011ec..02ec05e8a9be 100644
--- a/pkgs/applications/science/misc/openmodelica/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/default.nix
@@ -1,7 +1,8 @@
-{stdenv, fetchgit, fetchsvn, autoconf, automake, libtool, gfortran, clang, cmake, gnumake,
-hwloc, jre, liblapack, blas, hdf5, expat, ncurses, readline, qt4, webkit, which,
-lp_solve, omniorb, sqlite, libatomic_ops, pkgconfig, file, gettext, flex, bison,
-doxygen, boost, openscenegraph, gnome2, pangox_compat, xorg, git, bash, gtk2, makeWrapper }:
+{stdenv, fetchFromGitHub, fetchgit, fetchsvn, autoconf, automake, libtool,
+gfortran, clang, cmake, gnumake, hwloc, jre, openblas, hdf5, expat, ncurses,
+readline, qt4, webkit, which, lp_solve, omniorb, sqlite, libatomic_ops,
+pkgconfig, file, gettext, flex, bison, doxygen, boost, openscenegraph, gnome2,
+pangox_compat, xorg, git, bash, gtk2, makeWrapper }:
 
 let
 
@@ -9,16 +10,23 @@ let
 
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "openmodelica";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenModelica";
+    repo = "OpenModelica";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "00vbhvqm79pndx03g1azdsv12yraxnwa5j4sqy5w35bm448ahzjp";
+  };
 
-  src = fetchgit (import ./src-main.nix);
-
-  buildInputs = [autoconf cmake automake libtool gfortran clang gnumake
-    hwloc jre liblapack blas hdf5 expat ncurses readline qt4 webkit which
-    lp_solve omniorb sqlite libatomic_ops pkgconfig file gettext flex bison
-    doxygen boost openscenegraph gnome2.gtkglext pangox_compat xorg.libXmu
-    git gtk2 makeWrapper];
+  buildInputs = [autoconf cmake automake libtool gfortran clang gnumake hwloc
+    jre openblas hdf5 expat ncurses readline qt4 webkit which lp_solve omniorb
+    sqlite libatomic_ops pkgconfig file gettext flex bison doxygen boost
+    openscenegraph gnome2.gtkglext pangox_compat xorg.libXmu git gtk2
+    makeWrapper];
 
   hardeningDisable = [ "format" ];
 
@@ -40,18 +48,15 @@ stdenv.mkDerivation {
     for e in $(cd $out/bin && ls); do
       wrapProgram $out/bin/$e \
         --prefix PATH : "${gnumake}/bin" \
-        --prefix LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ liblapack blas ]}"
+        --prefix LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ openblas ]}"
     done
   '';
 
   meta = with stdenv.lib; {
-    description = "OpenModelica is an open-source Modelica-based modeling and simulation environment";
+    description = "An open-source Modelica-based modeling and simulation environment";
     homepage    = "https://openmodelica.org";
     license     = licenses.gpl3;
     maintainers = with maintainers; [ smironov ];
     platforms   = platforms.linux;
-    broken      = true;
   };
 }
-
-
