From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ninja: move out of pythonPackages
Date: Sat, 11 May 2013 10:05:52 +0000
Message-ID: <521.patch.5ab346a32766@nixpkgs.nixlore.dev>
In-Reply-To: <521@nixpkgs.nixlore.dev>
References: <521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521/commits/5ab346a327667763326b1c2a4661ac4e2dd42897
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ninja is a build system written in C++ that just happens to use python
to build/install *itself*. It is not a "python package".

After this commit, ninja will be at pkgs.ninja instead of
pkgs.pythonPackages.ninja.
---
 .../tools/build-managers/ninja/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            | 22 ---------------
 3 files changed, 30 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/ninja/default.nix

diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
new file mode 100644
index 000000000000..cf6eee99e1de
--- /dev/null
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, unzip, python, asciidoc, re2c }:
+
+stdenv.mkDerivation rec {
+  name = "ninja-1.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/martine/ninja/archive/v1.2.0.zip";
+    sha256 = "15ynh806ah37bqb57hcs3mj2g82900sncp6n3bssfggb4azgjlh3";
+  };
+
+  buildInputs = [ python asciidoc unzip re2c ];
+
+  buildPhase = ''
+    python bootstrap.py
+    asciidoc doc/manual.asciidoc
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ninja $out/bin/
+
+    mkdir -p $out/share/doc/ninja
+    cp doc/manual.asciidoc $out/share/doc/ninja/
+    cp doc/manual.html $out/share/doc/ninja/
+  '';
+
+  homepage = http://martine.github.io/ninja/;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e31d3042972..852f9a709390 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3328,6 +3328,8 @@ let
     licenseAccepted = (config.neoload.accept_license or false);
   };
 
+  ninja = callPackage ../development/tools/build-managers/ninja { };
+
   noweb = callPackage ../development/tools/literate-programming/noweb { };
 
   omake = callPackage ../development/tools/ocaml/omake { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd62e3b868b5..b764667d8266 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2603,28 +2603,6 @@ pythonPackages = python.modules // rec {
    };
  });
 
-  ninja = pkgs.stdenv.mkDerivation rec {
-    name = "ninja-1.2.0";
-    src = fetchurl {
-      url = "https://github.com/martine/ninja/archive/v1.2.0.zip";
-      sha256 = "15ynh806ah37bqb57hcs3mj2g82900sncp6n3bssfggb4azgjlh3";
-    };
-    buildInputs = [ python pkgs.asciidoc pkgs.unzip pkgs.re2c ];
-    buildPhase = ''
-      python bootstrap.py
-      asciidoc doc/manual.asciidoc
-    '';
-    installPhase = ''
-      mkdir -p $out/bin
-      cp ninja $out/bin/
-
-      mkdir -p $out/share/doc/ninja
-      cp doc/manual.asciidoc $out/share/doc/ninja/
-      cp doc/manual.html $out/share/doc/ninja/
-    '';
-    homepage = http://martine.github.io/ninja/;
-  };
-
   nose = buildPythonPackage rec {
     name = "nose-1.2.1";
 
