From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] satysfi: init at 2018-03-07
Date: Wed, 07 Mar 2018 16:05:32 +0000
Message-ID: <36428.patch.4a35e9f2b962@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428/commits/4a35e9f2b962047c2ed572c9d2879308aa0ea665
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/satysfi/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  5 +++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/satysfi/default.nix

diff --git a/pkgs/development/ocaml-modules/satysfi/default.nix b/pkgs/development/ocaml-modules/satysfi/default.nix
new file mode 100644
index 000000000000..81fcf08269a7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/satysfi/default.nix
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
+    name = "satysfi";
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
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f77de1057e57..ed74a5295b8d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -644,6 +644,11 @@ let
 
     safepass = callPackage ../development/ocaml-modules/safepass { };
 
+    satysfi =
+      if lib.versionOlder "4.06" ocaml.version
+      then callPackage ../development/ocaml-modules/satysfi { }
+      else null;
+
     sedlex = callPackage ../development/ocaml-modules/sedlex { };
 
     sqlite3EZ = callPackage ../development/ocaml-modules/sqlite3EZ { };
