From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] giac, xcas: init at 1.4.9
Date: Sat, 30 Sep 2017 10:33:11 +0000
Message-ID: <29947.patch.79df9105bab9@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947/commits/79df9105bab9a7bc96f2b00391a03b3c242ab024
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/giac/default.nix             | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/science/math/giac/default.nix

diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
new file mode 100644
index 000000000000..d1645bf90107
--- /dev/null
+++ b/pkgs/applications/science/math/giac/default.nix
@@ -0,0 +1,63 @@
+{stdenv, fetchurl, gmp, mpfr, pari, ntl, gsl, blas,
+readline, gettext, liblapackWithAtlas, bison, yacc, flex,
+mpfi,  libpng, libao, gfortran, texlive, hevea, perl,
+enableGui ? true, mesa ? null, xorg ? null, fltk ? null,
+}:
+
+assert enableGui -> mesa != null && xorg != null && fltk != null;
+
+stdenv.mkDerivation rec {
+  name = "giac-${version}";
+  version = "1.4.9";
+
+  src = fetchurl {
+    url = "https://www-fourier.ujf-grenoble.fr/~parisse/giac/${name}.tar.bz2";
+    sha256 = "1n7xxgpqrsq7cv5wgcmgag6jvxw5wijkf1yv1r5aizlf1rc7dhai";
+  };
+
+
+  patchPhase = ''
+    for i in doc/*/Makefile* ; do
+      substituteInPlace "$i" --replace "/bin/cp" "cp";
+    done;
+    '';
+
+  nativeBuildInputs = [
+    texlive.combined.scheme-small hevea
+  ];
+
+  buildInputs = [
+    gmp mpfr pari ntl gsl mpfi liblapackWithAtlas bison yacc flex readline
+    gettext blas libpng gfortran perl
+  ] ++ stdenv.lib.optionals enableGui [
+    mesa fltk xorg.libX11
+  ];
+
+  enableParallelBuilding = true;
+  hardeningDisable = [ "format" "bindnow" "relro" ];
+
+  configureFlags = [
+      "--enable-gc" "--enable-png" "--enable-gsl" "--enable-lapack"
+      "--enable-pari" "--enable-ntl" "--enable-gmpxx" # "--enable-cocoa"
+      "--enable-ao" ] ++ stdenv.lib.optionals enableGui [
+      "--enable-gui" "--with-x"
+    ];
+
+  postInstall = ''
+    # example Makefiles contain the full path to some commands
+    # notably texlive, and we don't want texlive to become a runtime
+    # dependency
+    for file in $(find $out -name Makefile) ; do
+      sed -i "s@/nix/store/[^/]*/bin/@@" "$file" ;
+    done;
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A free computer algebra system (CAS)";
+    homepage = "https://www-fourier.ujf-grenoble.fr/~parisse/giac.html";
+    license = licenses.gpl3Plus;
+    ## xcas is buildable on darwin but there are specific instructions I could
+    ## not test
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbd6a59088dc..24d8aa5ddaf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18435,6 +18435,9 @@ with pkgs;
 
   gfan = callPackage ../applications/science/math/gfan {};
 
+  xcas = callPackage ../applications/science/math/giac { };
+  giac = xcas.override { enableGui = false;};
+
   ginac = callPackage ../applications/science/math/ginac { };
 
   glucose = callPackage ../applications/science/logic/glucose { };
