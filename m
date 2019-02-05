From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python doc: update virtualenv section
Date: Tue, 05 Feb 2019 09:20:34 +0000
Message-ID: <55265.patch.dff3da7e66bc@nixpkgs.nixlore.dev>
In-Reply-To: <55265@nixpkgs.nixlore.dev>
References: <55265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55265/commits/dff3da7e66bc43e49141af82ba8b8bcf416e9cc1
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make it easy to switch python 2/3
- add glibcLocales dep (not sure it is still required after https://github.com/NixOS/nixpkgs/pull/54485
  but manual is also used by users of Nixpkgs versions <19.03)
- use `mkShell`
- use `libffi`, as it is required for Python3 `cryptography` (in my setup it worked with Python2 without this dep)
- set PYTHONPATH. Either this or `source venv/bin/activate` was missing.

Closes https://github.com/NixOS/nixpkgs/pull/46909
---
 doc/languages-frameworks/python.section.md | 35 +++++++++++++---------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index acd2bf769b0d..4f42f40aaab4 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1000,16 +1000,17 @@ Create this `default.nix` file, together with a `requirements.txt` and simply ex
 
 ```nix
 with import <nixpkgs> {};
-with pkgs.python27Packages;
+let
+  python = python3;
 
-stdenv.mkDerivation {
-  name = "impurePythonEnv";
+in mkShell {
   buildInputs = [
     # these packages are required for virtualenv and pip to work:
     #
-    python27Full
-    python27Packages.virtualenv
-    python27Packages.pip
+    python
+    python.pkgs.virtualenv
+    python.pkgs.pip
+    glibcLocales # for 'nix-shell --pure'
     # the following packages are related to the dependencies of your python
     # project.
     # In this particular example the python modules listed in the
@@ -1017,27 +1018,33 @@ stdenv.mkDerivation {
     # in order to compile any binary extensions they may require.
     #
     taglib
+    libffi
     openssl
     git
     libxml2
     libxslt
     libzip
     stdenv
-    zlib ];
-  src = null;
+    zlib
+  ];
   shellHook = ''
-  # set SOURCE_DATE_EPOCH so that we can use python wheels
-  SOURCE_DATE_EPOCH=$(date +%s)
-  virtualenv --no-setuptools venv
-  export PATH=$PWD/venv/bin:$PATH
-  pip install -r requirements.txt
+    DIR="${builtins.toPath ./.}"
+    VENV_DIR="$DIR/venv"
+    SOURCE_DATE_EPOCH=$(date +%s) # required for python wheels
+
+    virtualenv --no-setuptools "$VENV_DIR"
+
+    export PYTHONPATH="$VENV_DIR/${python.sitePackages}:$PYTHONPATH"
+    export PATH="$VENV_DIR/bin:$PATH"
+
+    pip install -r "$DIR/requirements.txt"
   '';
 }
 ```
 
 Note that the `pip install` is an imperative action. So every time `nix-shell`
 is executed it will attempt to download the python modules listed in
-requirements.txt. However these will be cached locally within the `virtualenv`
+requirements.txt. However these will be cached locally within the `venv`
 folder and not downloaded again.
 
 ### How to override a Python package from `configuration.nix`?
