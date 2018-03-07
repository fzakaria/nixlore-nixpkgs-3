From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix location
Date: Wed, 07 Mar 2018 16:05:34 +0000
Message-ID: <36428.patch.2975e97da409@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428/commits/2975e97da4093c2cea2a62f0aacaad879d723785
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/satysfi/default.nix         | 40 -------------------
 pkgs/tools/typesetting/satysfi/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/ocaml-packages.nix             |  5 ---
 4 files changed, 42 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/satysfi/default.nix
 create mode 100644 pkgs/tools/typesetting/satysfi/default.nix

diff --git a/pkgs/development/ocaml-modules/satysfi/default.nix b/pkgs/development/ocaml-modules/satysfi/default.nix
deleted file mode 100644
index 8e50fdfbf71c..000000000000
--- a/pkgs/development/ocaml-modules/satysfi/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, fetchzip, fetchFromGitHub, ocaml, ocamlbuild, findlib, menhir,
-  ppx_deriving, uutf, result, core_kernel, bitv, batteries, yojson, camlimages }:
-let
-  lm = fetchzip {
-    url = "http://www.gust.org.pl/projects/e-foundry/latin-modern/download/lm2.004otf.zip";
-    sha256 = "1mc88fbhfd2wki2vr700pgv96smya6d1z783xs3mfy138yb6ga2p";
-    stripRoot = false;
-  };
-  lm-math = fetchzip {
-    url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/latinmodern-math-1959.zip";
-    sha256 = "15l3lxjciyjmbh0q6jjvzz16ibk4ij79in9fs47qhrfr2wrddpvs";
-    stripRoot = false;
-  };
-in
-  stdenv.mkDerivation rec {
-    name = "satysfi-${version}";
-    version = "2018-03-07";
-    src = fetchFromGitHub {
-      owner = "gfngfn";
-      repo = "SATySFi";
-      rev = "a050ec0906d083682c630b0dea68887415b5f53d";
-      sha256 = "12bhl7s2kc02amr8rm71pihj203f2j15y5j0kz3swgsw0gqh81gv";
-      fetchSubmodules = true;
-    };
-    buildInputs = [ findlib menhir ppx_deriving uutf result core_kernel bitv
-      batteries yojson camlimages ];
-    nativeBuildInputs = [ ocaml ocamlbuild ];
-    installPhase = ''
-      cp -r ${lm}/* lib-satysfi/dist/fonts/
-      cp -r ${lm-math}/otf/latinmodern-math.otf lib-satysfi/dist/fonts/
-      make install PREFIX=$out LIBDIR=$out/share/satysfi
-    '';
-
-    meta = with stdenv.lib; {
-      homepage = https://github.com/gfngfn/SATySFi;
-      description = "A statically-typed, functional typesetting system";
-      license = licenses.lgpl3;
-      maintainers = [ maintainers.mt-caret ];
-    };
-  }
diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
new file mode 100644
index 000000000000..8e50fdfbf71c
--- /dev/null
+++ b/pkgs/tools/typesetting/satysfi/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchzip, fetchFromGitHub, ocaml, ocamlbuild, findlib, menhir,
+  ppx_deriving, uutf, result, core_kernel, bitv, batteries, yojson, camlimages }:
+let
+  lm = fetchzip {
+    url = "http://www.gust.org.pl/projects/e-foundry/latin-modern/download/lm2.004otf.zip";
+    sha256 = "1mc88fbhfd2wki2vr700pgv96smya6d1z783xs3mfy138yb6ga2p";
+    stripRoot = false;
+  };
+  lm-math = fetchzip {
+    url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/latinmodern-math-1959.zip";
+    sha256 = "15l3lxjciyjmbh0q6jjvzz16ibk4ij79in9fs47qhrfr2wrddpvs";
+    stripRoot = false;
+  };
+in
+  stdenv.mkDerivation rec {
+    name = "satysfi-${version}";
+    version = "2018-03-07";
+    src = fetchFromGitHub {
+      owner = "gfngfn";
+      repo = "SATySFi";
+      rev = "a050ec0906d083682c630b0dea68887415b5f53d";
+      sha256 = "12bhl7s2kc02amr8rm71pihj203f2j15y5j0kz3swgsw0gqh81gv";
+      fetchSubmodules = true;
+    };
+    buildInputs = [ findlib menhir ppx_deriving uutf result core_kernel bitv
+      batteries yojson camlimages ];
+    nativeBuildInputs = [ ocaml ocamlbuild ];
+    installPhase = ''
+      cp -r ${lm}/* lib-satysfi/dist/fonts/
+      cp -r ${lm-math}/otf/latinmodern-math.otf lib-satysfi/dist/fonts/
+      make install PREFIX=$out LIBDIR=$out/share/satysfi
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = https://github.com/gfngfn/SATySFi;
+      description = "A statically-typed, functional typesetting system";
+      license = licenses.lgpl3;
+      maintainers = [ maintainers.mt-caret ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5c017f8d93a..ead48c9fe485 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20466,6 +20466,8 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
+  satysfi = ocaml-ng.ocamlPackages_4_06.callPackage ../tools/typesetting/satysfi { };
+
   sc-controller = pythonPackages.callPackage ../misc/drivers/sc-controller {
     inherit libusb1; # Shadow python.pkgs.libusb1.
     librsvg = librsvg.override { enableIntrospection = true; };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ed74a5295b8d..f77de1057e57 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -644,11 +644,6 @@ let
 
     safepass = callPackage ../development/ocaml-modules/safepass { };
 
-    satysfi =
-      if lib.versionOlder "4.06" ocaml.version
-      then callPackage ../development/ocaml-modules/satysfi { }
-      else null;
-
     sedlex = callPackage ../development/ocaml-modules/sedlex { };
 
     sqlite3EZ = callPackage ../development/ocaml-modules/sqlite3EZ { };
