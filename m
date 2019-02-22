From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs: remove ber_metaocaml/metaocaml_3_09
Date: Fri, 22 Feb 2019 14:23:08 +0000
Message-ID: <56190.patch.d7a4d7499392@nixpkgs.nixlore.dev>
In-Reply-To: <56190@nixpkgs.nixlore.dev>
References: <56190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56190/commits/d7a4d7499392d3f290bd9896b67d86ff1d351e7e
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ancient MetaOCaml 3.09 compiler is no longer supported or developed,
and everything has moved to BER MetaOCaml for several years now.

Similarly, now that we have metaocamlPackages and 'metaocaml' reserved
for the mainline BER patch, we can drop the redundant 'ber_metaocaml'
package name as well.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../compilers/ocaml/metaocaml-3.09.nix        | 34 -------------------
 pkgs/top-level/aliases.nix                    |  2 ++
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/compilers/ocaml/metaocaml-3.09.nix

diff --git a/pkgs/development/compilers/ocaml/metaocaml-3.09.nix b/pkgs/development/compilers/ocaml/metaocaml-3.09.nix
deleted file mode 100644
index e9adbeff4904..000000000000
--- a/pkgs/development/compilers/ocaml/metaocaml-3.09.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, fetchurl, xlibsWrapper, ncurses }:
-
-stdenv.mkDerivation (rec {
-
-  name = "metaocaml-${version}";
-  version = "3.09-alpha-30";
-
-  src = fetchurl {
-    url = "http://www.metaocaml.org/dist/old/MetaOCaml_309_alpha_030.tar.gz";
-    sha256 = "0migbn0zwfb7yb24dy7qfqi19sv3drqcv4369xi7xzpds2cs35fd";
-  };
-
-  prefixKey = "-prefix ";
-  configureFlags = ["-no-tk" "-x11lib" xlibsWrapper];
-  buildFlags = "world bootstrap world.opt";
-  buildInputs = [xlibsWrapper ncurses];
-  installTargets = "install installopt";
-  patchPhase = ''
-    CAT=$(type -tp cat)
-    sed -e "s@/bin/cat@$CAT@" -i config/auto-aux/sharpbang
-  '';
-  postBuild = ''
-    mkdir -p $out/include
-    ln -sv $out/lib/ocaml/caml $out/include/caml
-  '';
-
-  meta = {
-    homepage = http://www.metaocaml.org/;
-    license = with stdenv.lib.licenses; [ qpl lgpl2 ];
-    description = "A compiled, type-safe, multi-stage programming language";
-    broken = true;
-  };
-
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7634a678e74d..45220a896af4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -47,6 +47,8 @@ mapAliases ({
   at_spi2_core = at-spi2-core; # added 2018-02-25
   bar-xft = lemonbar-xft;  # added 2015-01-16
   bashCompletion = bash-completion; # Added 2016-09-28
+  ber_metaocaml = throw "deprecated; use 'metaocaml' and 'metaocamlPackages' instead";
+  metaocaml_3_09 = throw "removed; use the newer BER MetaOcaml, available in 'metaocaml' and 'metaocamlPackages'";
   bridge_utils = bridge-utils;  # added 2015-02-20
   btrfsProgs = btrfs-progs; # added 2016-01-03
   buildbot = pythonPackages.buildbot; # added 2018-10-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56d11752cbff..f40193015f4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7443,10 +7443,6 @@ in
 
   orc = callPackage ../development/compilers/orc { };
 
-  metaocaml_3_09 = callPackage ../development/compilers/ocaml/metaocaml-3.09.nix { };
-
-  ber_metaocaml = callPackage ../development/compilers/ocaml/ber-metaocaml.nix { };
-
   ocaml_make = callPackage ../development/ocaml-modules/ocamlmake { };
 
   ocaml-top = callPackage ../development/tools/ocaml/ocaml-top { };
