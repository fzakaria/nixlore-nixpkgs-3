From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: support older Python versions
Date: Mon, 28 Dec 2026 22:45:25 +0000
Message-ID: <608698.patch.7f94ba146baf@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698/commits/7f94ba146baf45280a088ad67208c545bd6f761d
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex / gpt-6.3-astra
Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../python-modules/sphinx/default.nix         | 78 +++++++++++++---
 .../python-modules/sphinx/test-patches.nix    | 88 +++++++++++++++++++
 2 files changed, 153 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinx/test-patches.nix

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index aa484e77cdfb..aa2becd2495f 100644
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
@@ -39,17 +41,54 @@
   breathe,
 }:
 
-buildPythonPackage rec {
+let
+  testPatches = import ./test-patches.nix { inherit fetchpatch2; };
+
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
+        ]
+        ++ testPatches.sphinx_8_1;
+      }
+    else if pythonOlder "3.12" then
+      {
+        version = "9.0.4";
+        hash = "sha256-s8yYk8B2AOtPMriR0oDyZxwyZ48cNUl1224fQhDCUeQ=";
+        patches = testPatches.sphinx_9_0;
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
+buildPythonPackage (finalAttrs: {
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
+    tag = "v${finalAttrs.version}";
+    inherit (release) hash;
     postFetch = ''
       # Change ä to æ in file names, since ä can be encoded multiple ways on different
       # filesystems, leading to different hashes on different platforms.
@@ -57,9 +96,20 @@ buildPythonPackage rec {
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
+      ''
+    else
+      null;
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -81,7 +131,8 @@ buildPythonPackage rec {
     sphinxcontrib-serializinghtml
     # extra[docs]
     sphinxcontrib-websupport
-  ];
+  ]
+  ++ lib.optional (pythonOlder "3.11") tomli;
 
   pythonRelaxDeps = [ "docutils" ];
 
@@ -96,12 +147,12 @@ buildPythonPackage rec {
   ];
 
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
@@ -194,5 +245,6 @@ buildPythonPackage rec {
     homepage = "https://www.sphinx-doc.org";
     changelog = "https://www.sphinx-doc.org/en/master/changes.html";
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/sphinx/test-patches.nix b/pkgs/development/python-modules/sphinx/test-patches.nix
new file mode 100644
index 000000000000..29898bdff8fa
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx/test-patches.nix
@@ -0,0 +1,88 @@
+{ fetchpatch2 }:
+
+let
+  # Pygments 2.21 no longer escapes quotes in HTML.
+  pygments221 = fetchpatch2 {
+    name = "test-pygments-2.21.patch";
+    url = "https://github.com/sphinx-doc/sphinx/commit/b04a2101295ac3fb725b16111eda0284b6da4cca.patch?full_index=1";
+    # Both translation tests have the same context. Start the first hunk
+    # near the first test on these older branches so patch picks the right one.
+    postFetch = ''
+      sed -i 's/^@@ -1638,6 +1638,11 @@/@@ -1500,6 +1500,11 @@/' "$out"
+    '';
+    hash = "sha256-DG5n0UL58Yk4IcZtInr9xvs24Q9xENqbHNCIYd4v0Nw=";
+  };
+in
+{
+  sphinx_8_1 = [
+    # The Pygments 2.19 patch expects the annotations import in test_build_html_code.
+    (fetchpatch2 {
+      name = "test-html-import.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/3af48520d27e15a1c74c0d994ba8865d20894667.patch?full_index=1";
+      includes = [ "tests/test_builders/test_build_html_code.py" ];
+      hash = "sha256-lVR4nAuqVtFFzrx0Hnu/6vlshsw+1HCvC5jfwoVDfcE=";
+    })
+    (fetchpatch2 {
+      name = "test-pygments-2.19.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/5ff3740063c1ac57f17ecd697bcd06cc1de4e75c.patch?full_index=1";
+      # Skip a cleanup of a version check that differs in 8.1.
+      excludes = [ "tests/test_highlighting.py" ];
+      hash = "sha256-Zp1qn8kX9jcqcroqVZnuchg7eYsm8qTYf6A6YJ4HiRc=";
+    })
+
+    # Docutils 0.22 changed LaTeX labels and the state used by directives.
+    (fetchpatch2 {
+      name = "test-latex-labels.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/68d56109ff50dd81dd31d4a01e3dccbd006c50ee.patch?full_index=1";
+      hash = "sha256-mwGUA79aiYncj72iH8d4iO5AjvAyBagVqGHoa2UyMWY=";
+    })
+    (fetchpatch2 {
+      name = "test-directive-state.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/5355a78e790cef630d19a2ab47107b85c5d626e1.patch?full_index=1";
+      # Only update the fixture. The xfail markers never landed in 8.1.
+      hunks = [ 3 ];
+      hash = "sha256-ld6j5Q4VU2uc11tmgXyjdsUdzCS3iOJWdB1HtfU6q7g=";
+    })
+    (fetchpatch2 {
+      name = "test-directive-section-parents.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/0eae573102502030de6523def99f0b52d2ca2f41.patch?full_index=1";
+      includes = [ "tests/test_util/test_util_docutils_sphinx_directive.py" ];
+      # Remove section_parents without deleting an import absent in 8.1.
+      hunks = [ 2 ];
+      hash = "sha256-7BPYb7Nu7Jva9yyo8cp9a6dJ+h9cLYMRUZH8tnAy+8E=";
+    })
+    (fetchpatch2 {
+      name = "test-directive-parent.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/56939e92c295c03220928fe192d15d433f67ff2e.patch?full_index=1";
+      hash = "sha256-RKiplb6I3Yf2pOgAmTv4pDVxEsUbXfKe3OZoRhT4hXY=";
+    })
+
+    # Bring the viewcode fixture and its assertions in sync with the 2.21 fix.
+    (fetchpatch2 {
+      name = "test-viewcode-fixture.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/00ad109a39487c18bc02926dc78051fd3938a485.patch?full_index=1";
+      includes = [ "tests/roots/test-ext-viewcode/spam/mod1.py" ];
+      hash = "sha256-UnblBJcQ0X9TWmGUjMZfXoBY2jZbr5ELPm0ZfJqVkHI=";
+    })
+    (fetchpatch2 {
+      name = "test-viewcode-docstrings.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/c4daa95c09acd8041d274d24f1c31c31d2adb0cf.patch?full_index=1";
+      includes = [
+        "tests/roots/test-ext-viewcode/spam/mod1.py"
+        "tests/test_extensions/test_ext_viewcode.py"
+      ];
+      hash = "sha256-3ptBXAFfSMxQv+JXBv/qwHANnyV8ceC0PwV9C0afZ30=";
+    })
+    pygments221
+  ];
+
+  sphinx_9_0 = [
+    # Support the updated English stemmer in Snowball 3.1.
+    (fetchpatch2 {
+      name = "fix-test-stemmer.patch";
+      url = "https://github.com/sphinx-doc/sphinx/commit/c01b0eb640bbc3dbd8141f3ea08df9edaa78ab2c.patch?full_index=1";
+      hash = "sha256-Zi2WoYMSRg2xvbocj9XhEmXPAEebBokl9XyuSEpDaF0=";
+    })
+    pygments221
+  ];
+}
