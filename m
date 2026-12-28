From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: support older Python versions
Date: Mon, 28 Dec 2026 22:45:25 +0000
Message-ID: <608698.patch.ee59290df69b@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698/commits/ee59290df69bb132fb6f2107715f9e77fb3ceaca
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex / gpt-6.3-astra
Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../python-modules/sphinx/default.nix         | 115 ++++++++++++++++--
 1 file changed, 103 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index aa484e77cdfb..52257d068d88 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -4,6 +4,7 @@
   pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch2,
   isPyPy,
 
   # build-system
@@ -27,6 +28,7 @@
   sphinxcontrib-qthelp,
   sphinxcontrib-serializinghtml,
   sphinxcontrib-websupport,
+  tomli,
 
   # check phase
   defusedxml,
@@ -39,17 +41,58 @@
   breathe,
 }:
 
-buildPythonPackage rec {
+let
+  release =
+    if pythonOlder "3.11" then
+      {
+        version = "8.1.3";
+        hash = "sha256-AObNQz2gKoPHfvC5aoefynXfQMe3bnQpEx6KrLNQBoQ=";
+        patches = [
+          # Docutils 0.22 removed docutils.utils.roman.
+          (fetchpatch2 {
+            name = "docutils-roman.patch";
+            url = "https://github.com/sphinx-doc/sphinx/commit/2dfb0b907d54b187b5ddc8d4b6490f106f4d51a9.patch?full_index=1";
+            includes = [ "sphinx/writers/latex.py" ];
+            hash = "sha256-jv/HMu29Gu+GCHAC0Myu/mggnWFw9hp1TWA1Cgqk9pQ=";
+          })
+        ];
+      }
+    else if pythonOlder "3.12" then
+      {
+        version = "9.0.4";
+        hash = "sha256-s8yYk8B2AOtPMriR0oDyZxwyZ48cNUl1224fQhDCUeQ=";
+        patches = [
+          # Support the updated English stemmer in Snowball 3.1.
+          (fetchpatch2 {
+            name = "fix-test-stemmer.patch";
+            url = "https://github.com/sphinx-doc/sphinx/commit/c01b0eb640bbc3dbd8141f3ea08df9edaa78ab2c.patch?full_index=1";
+            hash = "sha256-Zi2WoYMSRg2xvbocj9XhEmXPAEebBokl9XyuSEpDaF0=";
+          })
+        ];
+      }
+    else if pythonOlder "3.13" then
+      {
+        version = "9.1.1";
+        hash = "sha256-0i+g+MGiF18Wibd19WWFgIHL/A5u1KxI9MpPu5tMbDE=";
+      }
+    else
+      {
+        version = "9.2.0";
+        hash = "sha256-+rtGXOc8U2hd0Z1N8Y+ZucdgYFpppequSZ8ph6jB8dA=";
+      };
+in
+buildPythonPackage {
   pname = "sphinx";
-  version = "9.2.0";
+  inherit (release) version;
   pyproject = true;
 
-  disabled = pythonOlder "3.13";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "sphinx-doc";
     repo = "sphinx";
-    tag = "v${version}";
+    tag = "v${release.version}";
+    inherit (release) hash;
     postFetch = ''
       # Change ä to æ in file names, since ä can be encoded multiple ways on different
       # filesystems, leading to different hashes on different platforms.
@@ -57,9 +100,40 @@ buildPythonPackage rec {
       mv tests/roots/test-images/{testimäge,testimæge}.png
       sed -i 's/testimäge/testimæge/g' tests/{test_build*.py,roots/test-images/index.rst}
     '';
-    hash = "sha256-+rtGXOc8U2hd0Z1N8Y+ZucdgYFpppequSZ8ph6jB8dA=";
   };
 
+  patches = release.patches or [ ];
+
+  postPatch =
+    if pythonOlder "3.11" then
+      ''
+        # Fix logging of undocumented modules (sphinx-doc/sphinx#13885).
+        substituteInPlace sphinx/ext/coverage.py \
+          --replace-fail 'but were not documented' 'but were not documented: %s'
+
+        # Docutils 0.22 changed figure IDs and directive state (#13610, #13883).
+        substituteInPlace tests/test_util/test_util_docutils_sphinx_directive.py \
+          --replace-fail 'state.parent = None' 'state.parent = state.document' \
+          --replace-fail 'section_level=0,' 'section_level=0, section_bubble_up_kludge=False,'
+        substituteInPlace tests/test_builders/test_build_latex.py \
+          --replace-fail "index:id2}}'" "index:id3}}'" \
+          --replace-fail "index:id1}}'" "index:id2}}'"
+
+        # Pygments 2.19 highlights whitespace after keywords (sphinx-doc/sphinx@5ff3740).
+        substituteInPlace tests/test_builders/test_build_html_code.py \
+          --replace-fail 'def</span> ' 'def</span><span class="w"> </span>'
+        substituteInPlace tests/test_directives/test_directive_code.py \
+          --replace-fail 'class</span> ' 'class</span><span class="w"> </span>'
+        substituteInPlace tests/test_intl/test_intl.py \
+          --replace-fail 'import</span> ' 'import</span><span class="w"> </span>'
+        substituteInPlace tests/test_extensions/test_ext_viewcode.py \
+          --replace-fail 'class</span> ' 'class</span><span> </span>'
+        substituteInPlace tests/test_builders/test_build_latex.py \
+          --replace-fail '\PYG{k}{def} ' '\PYG{k}{def}\PYG{+w}{ }'
+      ''
+    else
+      null;
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -81,7 +155,8 @@ buildPythonPackage rec {
     sphinxcontrib-serializinghtml
     # extra[docs]
     sphinxcontrib-websupport
-  ];
+  ]
+  ++ lib.optional (pythonOlder "3.11") tomli;
 
   pythonRelaxDeps = [ "docutils" ];
 
@@ -95,13 +170,28 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  preCheck =
+    if pythonOlder "3.12" then
+      ''
+        # Pygments 2.21 no longer escapes quotes in HTML (sphinx-doc/sphinx#14611).
+        substituteInPlace \
+          tests/test_builders/test_build_html_code.py \
+          tests/test_extensions/test_ext_viewcode.py \
+          tests/test_highlighting.py \
+          tests/test_intl/test_intl.py \
+          --replace-fail '&quot;' '"'
+        substituteInPlace tests/test_intl/test_intl.py --replace-fail '&#39;' "'"
+      ''
+    else
+      null;
+
   disabledTestPaths = lib.optionals isPyPy [
-    # internals are asserted which are sightly different in PyPy
-    "tests/test_ext_autodoc/test_ext_autodoc.py"
-    "tests/test_ext_autodoc/test_ext_autodoc_autoclass.py"
-    "tests/test_ext_autodoc/test_ext_autodoc_autofunction.py"
-    "tests/test_ext_autodoc/test_ext_autodoc_automodule.py"
-    "tests/test_ext_autodoc/test_ext_autodoc_preserve_defaults.py"
+    # PyPy internals differ. Autodoc tests moved in Sphinx 9.
+    "tests/*/test_ext_autodoc.py"
+    "tests/*/test_ext_autodoc_autoclass.py"
+    "tests/*/test_ext_autodoc_autofunction.py"
+    "tests/*/test_ext_autodoc_automodule.py"
+    "tests/*/test_ext_autodoc_preserve_defaults.py"
     "tests/test_util/test_util_inspect.py"
     "tests/test_util/test_util_typing.py"
   ];
@@ -194,5 +284,6 @@ buildPythonPackage rec {
     homepage = "https://www.sphinx-doc.org";
     changelog = "https://www.sphinx-doc.org/en/master/changes.html";
     license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.ulysseszhan ];
   };
 }
