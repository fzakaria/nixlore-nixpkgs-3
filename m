From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.poetry: Inherit package from top-level
Date: Mon, 13 Jan 2020 15:57:09 +0000
Message-ID: <77629.patch.82314529f46f@nixpkgs.nixlore.dev>
In-Reply-To: <77629@nixpkgs.nixlore.dev>
References: <77629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77629/commits/82314529f46fd71992fb246447139844b899a22f
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry/default.nix         | 93 -------------------
 .../python-modules/poetry/glob2.nix           | 11 ---
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 3 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/development/python-modules/poetry/default.nix
 delete mode 100644 pkgs/development/python-modules/poetry/glob2.nix

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
deleted file mode 100644
index 8f1136c46546..000000000000
--- a/pkgs/development/python-modules/poetry/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, callPackage
-, isPy27, isPy34
-, cleo
-, requests
-, cachy
-, requests-toolbelt
-, pyrsistent
-, pyparsing
-, cachecontrol
-, lockfile
-, pkginfo
-, html5lib
-, shellingham
-, subprocess32
-, tomlkit
-, typing
-, pathlib2
-, virtualenv
-, functools32
-, pytest
-, jsonschema
-}:
-
-let
-  cleo6 = cleo.overridePythonAttrs (oldAttrs: rec {
-    version = "0.6.8";
-    src = fetchPypi {
-      inherit (oldAttrs) pname;
-      inherit version;
-      sha256 = "06zp695hq835rkaq6irr1ds1dp2qfzyf32v60vxpd8rcnxv319l5";
-    };
-  });
-  glob2 = callPackage ./glob2.nix { };
-
-in buildPythonPackage rec {
-  pname = "poetry";
-  version = "0.12.17";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0gxwcd65qjmzqzppf53x51sic1rbcd9py6cdzx3aprppipimslvf";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py --replace \
-      "requests-toolbelt>=0.8.0,<0.9.0" \
-      "requests-toolbelt>=0.8.0,<0.10.0" \
-      --replace 'pyrsistent>=0.14.2,<0.15.0' 'pyrsistent>=0.14.2,<0.16.0'
-  '';
-
-  format = "pyproject";
-
-  propagatedBuildInputs = [
-    cachy
-    cleo6
-    requests
-    cachy
-    requests-toolbelt
-    jsonschema
-    pyrsistent
-    pyparsing
-    cachecontrol
-    lockfile
-    pkginfo
-    html5lib
-    shellingham
-    tomlkit
-  ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 glob2 ]
-    ++ lib.optionals isPy27 [ virtualenv functools32 subprocess32 ];
-
-  postInstall = ''
-    mkdir -p "$out/share/bash-completion/completions"
-    "$out/bin/poetry" completions bash > "$out/share/bash-completion/completions/poetry"
-    mkdir -p "$out/share/zsh/vendor-completions"
-    "$out/bin/poetry" completions zsh > "$out/share/zsh/vendor-completions/_poetry"
-    mkdir -p "$out/share/fish/vendor_completions.d"
-    "$out/bin/poetry" completions fish > "$out/share/fish/vendor_completions.d/poetry.fish"
-  '';
-
-  # No tests in Pypi tarball
-  doCheck = false;
-  checkInputs = [ pytest ];
-  checkPhase = ''
-    pytest tests
-  '';
-
-  meta = with lib; {
-    homepage = https://github.com/sdispater/poetry;
-    description = "Python dependency management and packaging made easy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jakewaksbaum ];
-  };
-}
diff --git a/pkgs/development/python-modules/poetry/glob2.nix b/pkgs/development/python-modules/poetry/glob2.nix
deleted file mode 100644
index ca7d203492dd..000000000000
--- a/pkgs/development/python-modules/poetry/glob2.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "glob2";
-  version = "0.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1miyz0pjyji4gqrzl04xsxcylk3h2v9fvi7hsg221y11zy3adc7m";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8c718e8771d..eac57a26e877 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -954,7 +954,9 @@ in {
 
   pims = callPackage ../development/python-modules/pims { };
 
-  poetry = callPackage ../development/python-modules/poetry { };
+  poetry = pkgs.poetry.override {
+    inherit python;
+  };
 
   polyline = callPackage ../development/python-modules/polyline { };
 
