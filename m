From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages: use pytest.runTests in several places
Date: Tue, 01 Jan 2019 12:21:35 +0000
Message-ID: <53142.patch.06056d16472d@nixpkgs.nixlore.dev>
In-Reply-To: <53142@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142/commits/06056d16472d55b42687b65de362b2300c42d38a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astor/default.nix          | 15 +++--
 .../python-modules/datashape/default.nix      | 18 ++++--
 .../python-modules/libarchive-c/default.nix   | 10 +++-
 .../python-modules/odo/default.nix            | 13 ++--
 .../python-modules/pandas/default.nix         | 60 +++++++++----------
 .../python-modules/pip-tools/default.nix      | 43 ++++++-------
 .../python-modules/prompt_toolkit/1.nix       |  8 ++-
 .../python-modules/prompt_toolkit/default.nix |  7 ++-
 .../python-modules/pyocr/default.nix          | 49 +++++++--------
 .../python-modules/pyopenssl/default.nix      | 19 ++----
 .../python-modules/pyzmq/default.nix          | 23 +++----
 .../python-modules/shapely/default.nix        | 13 ++--
 .../python-modules/toolz/default.nix          | 11 +---
 .../python-modules/traitlets/default.nix      |  8 +--
 .../python-modules/trio/default.nix           | 13 +++-
 15 files changed, 162 insertions(+), 148 deletions(-)

diff --git a/pkgs/development/python-modules/astor/default.nix b/pkgs/development/python-modules/astor/default.nix
index 687808461feb..4d2fc9eda162 100644
--- a/pkgs/development/python-modules/astor/default.nix
+++ b/pkgs/development/python-modules/astor/default.nix
@@ -9,11 +9,18 @@ buildPythonPackage rec {
     sha256 = "95c30d87a6c2cf89aa628b87398466840f0ad8652f88eb173125a6df8533fb8d";
   };
 
-  # disable tests broken with python3.6: https://github.com/berkerpeksag/astor/issues/89
   checkInputs = [ pytest ];
-  checkPhase = ''
-    py.test -k 'not check_expressions and not check_astunparse and not test_convert_stdlib and not test_codegen_as_submodule and not test_codegen_from_root'
-  '';
+
+  # disable tests broken with python3.6: https://github.com/berkerpeksag/astor/issues/89
+  checkPhase = pytest.runTests {
+    disabledTests = [
+      "check_expressions"
+      "check_astunparse"
+      "test_convert_stdlib"
+      "test_codegen_as_submodule"
+      "test_codegen_from_root"
+    ];
+  };
 
   meta = with stdenv.lib; {
     description = "Library for reading, writing and rewriting python AST";
diff --git a/pkgs/development/python-modules/datashape/default.nix b/pkgs/development/python-modules/datashape/default.nix
index 4fcb38e7b36b..9b6359a55c82 100644
--- a/pkgs/development/python-modules/datashape/default.nix
+++ b/pkgs/development/python-modules/datashape/default.nix
@@ -31,11 +31,19 @@ in buildPythonPackage rec {
   checkInputs = [ pytest mock ];
   propagatedBuildInputs = [ numpy multipledispatch dateutil ];
 
-  # Disable several tests
-  # https://github.com/blaze/datashape/issues/232
-  checkPhase = ''
-    py.test -k "not test_validate and not test_nested_iteratables and not test_validate_dicts and not test_tuples_can_be_records_too" datashape/tests
-  '';
+  checkPhase = pytest.runTests {
+    # Disable several tests
+    # https://github.com/blaze/datashape/issues/232
+    disabledTests = [
+      "test_validate"
+      "test_nested_iteratables"
+      "test_validate_dicts"
+      "test_tuples_can_be_records_too"
+    ];
+    targets = [
+      "datashape/tests"
+    ];
+  };
 
   meta = {
     homepage = https://github.com/ContinuumIO/datashape;
diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 52cca5d36fb6..20a18ed2e092 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -25,9 +25,13 @@ buildPythonPackage rec {
       "find_library('archive')" "'${libarchive.lib}/lib/libarchive${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
-  checkPhase = ''
-    py.test tests -k 'not test_check_archiveentry_with_unicode_entries_and_name_zip and not test_check_archiveentry_using_python_testtar'
-  '';
+  checkPhase = pytest.runTests {
+    targets = [ "tests "];
+    disabledTests = [
+      "test_check_archiveentry_with_unicode_entries_and_name_zip"
+      "test_check_archiveentry_using_python_testtar"
+    ];
+  };
 
   meta = with stdenv.lib; {
     homepage = https://github.com/Changaco/python-libarchive-c;
diff --git a/pkgs/development/python-modules/odo/default.nix b/pkgs/development/python-modules/odo/default.nix
index f18420b676b7..e46cf4e22288 100644
--- a/pkgs/development/python-modules/odo/default.nix
+++ b/pkgs/development/python-modules/odo/default.nix
@@ -26,18 +26,19 @@ buildPythonPackage rec {
   checkInputs = [ pytest dask ];
   propagatedBuildInputs = [ datashape numpy pandas toolz multipledispatch networkx ];
 
-  # Disable failing tests
-  # https://github.com/blaze/odo/issues/609
-  checkPhase = ''
-    py.test -k "not test_numpy_asserts_type_after_dataframe" odo/tests
-  '';
+  checkPhase = pytest.runTests {
+    targets = [ "odo/tests" ];
+    # Disable failing tests
+    # https://github.com/blaze/odo/issues/609
+    disabledTests = [ "test_numpy_asserts_type_after_dataframe" ];
+  };
 
   meta = {
     homepage = https://github.com/ContinuumIO/odo;
     description = "Data migration utilities";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ fridh ];
-    # incomaptible with Networkx 2
+    # incompatible with Networkx 2
     # see https://github.com/blaze/odo/pull/601
     broken = true;
   };
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 839e7f1e8192..20e14d5a9dba 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -65,46 +65,44 @@ in buildPythonPackage rec {
                 "['pandas/src/klib', 'pandas/src', '$cpp_sdk']"
   '';
 
-
-  disabledTests = stdenv.lib.concatMapStringsSep " and " (s: "not " + s) ([
-    # since dateutil 0.6.0 the following fails: test_fallback_plural, test_ambiguous_flags, test_ambiguous_compat
-    # was supposed to be solved by https://github.com/dateutil/dateutil/issues/321, but is not the case
-    "test_fallback_plural"
-    "test_ambiguous_flags"
-    "test_ambiguous_compat"
-    # Locale-related
-    "test_names"
-    "test_dt_accessor_datetime_name_accessors"
-    "test_datetime_name_accessors"
-    # Can't import from test folder
-    "test_oo_optimizable"
-    # Disable IO related tests because IO data is no longer distributed
-    "io"
-    # KeyError Timestamp
-    "test_to_excel"
-  ] ++ optionals isDarwin [
-    "test_locale"
-    "test_clipboard"
-  ]);
-
   doCheck = !stdenv.isAarch64; # upstream doesn't test this architecture
 
-  checkPhase = ''
-    runHook preCheck
-  ''
-  # TODO: Get locale and clipboard support working on darwin.
-  #       Until then we disable the tests.
-  + optionalString isDarwin ''
+  preCheck = optionalString isDarwin ''
+    # TODO: Get locale and clipboard support working on darwin.
+    #       Until then we disable the tests.
     # Fake the impure dependencies pbpaste and pbcopy
     echo "#!/bin/sh" > pbcopy
     echo "#!/bin/sh" > pbpaste
     chmod a+x pbcopy pbpaste
     export PATH=$(pwd):$PATH
-  '' + ''
-    LC_ALL="en_US.UTF-8" py.test $out/${python.sitePackages}/pandas --skip-slow --skip-network -k "$disabledTests"
-    runHook postCheck
   '';
 
+  checkPhase = pytest.runTests {
+    variables.LC_ALL = "en_US.UTF-8";
+    targets = [ "$out/${python.sitePackages}/pandas" ];
+    options = [ "--skip-slow" "--skip-network" ];
+    disabledTests = [
+      # since dateutil 0.6.0 the following fails: test_fallback_plural, test_ambiguous_flags, test_ambiguous_compat
+      # was supposed to be solved by https://github.com/dateutil/dateutil/issues/321, but is not the case
+      "test_fallback_plural"
+      "test_ambiguous_flags"
+      "test_ambiguous_compat"
+      # Locale-related
+      "test_names"
+      "test_dt_accessor_datetime_name_accessors"
+      "test_datetime_name_accessors"
+      # Can't import from test folder
+      "test_oo_optimizable"
+      # Disable IO related tests because IO data is no longer distributed
+      "io"
+      # KeyError Timestamp
+      "test_to_excel"
+    ] ++ optionals isDarwin [
+      "test_locale"
+      "test_clipboard"
+    ];
+  };
+
   meta = {
     # https://github.com/pandas-dev/pandas/issues/14866
     # pandas devs are no longer testing i686 so safer to assume it's broken
diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index de35a06d6d47..9a42e61f671d 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -15,27 +15,28 @@ buildPythonPackage rec {
   checkInputs = [ pytest git glibcLocales mock ];
   propagatedBuildInputs = [ pip click six first setuptools_scm ];
 
-  disabledTests = stdenv.lib.concatMapStringsSep " and " (s: "not " + s) [
-    # Depend on network tests:
-    "test_editable_package_vcs"
-    "test_generate_hashes_all_platforms"
-    "test_generate_hashes_without_interfering_with_each_other"
-    "test_realistic_complex_sub_dependencies"
-    "test_generate_hashes_with_editable"
-    "test_filter_pip_markes"
-    "test_get_hashes_local_repository_cache_miss"
-    # Expect specific version of "six":
-    "test_editable_package"
-    "test_input_file_without_extension"
-    "test_locally_available_editable_package_is_not_archived_in_cache_dir"
-    "test_no_candidates"
-    "test_no_candidates_pre"
-  ];
-
-  checkPhase = ''
-    export HOME=$(mktemp -d) VIRTUAL_ENV=1
-    py.test -k "${disabledTests}"
-  '';
+  checkPhase = pytest.runTests {
+    variables = {
+      HOME = "$(mktemp -d)";
+      VIRTUAL_ENV = "1";
+    };
+    disabledTests = [
+      # Depend on network tests:
+      "test_editable_package_vcs"
+      "test_generate_hashes_all_platforms"
+      "test_generate_hashes_without_interfering_with_each_other"
+      "test_realistic_complex_sub_dependencies"
+      "test_generate_hashes_with_editable"
+      "test_filter_pip_markes"
+      "test_get_hashes_local_repository_cache_miss"
+      # Expect specific version of "six":
+      "test_editable_package"
+      "test_input_file_without_extension"
+      "test_locally_available_editable_package_is_not_archived_in_cache_dir"
+      "test_no_candidates"
+      "test_no_candidates_pre"
+    ];
+  };
 
   meta = with stdenv.lib; {
     description = "Keeps your pinned dependencies fresh";
diff --git a/pkgs/development/python-modules/prompt_toolkit/1.nix b/pkgs/development/python-modules/prompt_toolkit/1.nix
index e9d44c83f1db..1132cfad9be4 100644
--- a/pkgs/development/python-modules/prompt_toolkit/1.nix
+++ b/pkgs/development/python-modules/prompt_toolkit/1.nix
@@ -16,11 +16,15 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "858588f1983ca497f1cf4ffde01d978a3ea02b01c8a26a8bbc5cd2e66d816917";
   };
-  checkPhase = ''
+
+  postPatch = ''
     rm prompt_toolkit/win32_types.py
-    py.test -k 'not test_pathcompleter_can_expanduser'
   '';
 
+  checkPhase = pytest.runTests {
+    disabledTests = [ "test_pathcompleter_can_expanduser" ];
+  };
+
   checkInputs = [ pytest ];
   propagatedBuildInputs = [ docopt six wcwidth pygments ];
 
diff --git a/pkgs/development/python-modules/prompt_toolkit/default.nix b/pkgs/development/python-modules/prompt_toolkit/default.nix
index cd0df6c52be7..8d69ea79b08a 100644
--- a/pkgs/development/python-modules/prompt_toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt_toolkit/default.nix
@@ -14,9 +14,10 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "0fgacqk73w7s932vy46pan2yp8rvjmlkag20xvaydh9mhf6h85zx";
   };
-  checkPhase = ''
-    py.test -k 'not test_pathcompleter_can_expanduser'
-  '';
+
+  checkPhase = pytest.runTests {
+    disabledTests = [ "test_pathcompleter_can_expanduser" ];
+  };
 
   checkInputs = [ pytest ];
   propagatedBuildInputs = [ six wcwidth ];
diff --git a/pkgs/development/python-modules/pyocr/default.nix b/pkgs/development/python-modules/pyocr/default.nix
index 47a73c9c80af..4a87a2e5cb3d 100644
--- a/pkgs/development/python-modules/pyocr/default.nix
+++ b/pkgs/development/python-modules/pyocr/default.nix
@@ -26,38 +26,31 @@ buildPythonPackage rec {
 
   postPatch = ''
     echo 'version = "${version}"' > src/pyocr/_version.py
-
-    # Disable specific tests that are probably failing because of this issue:
-    # https://github.com/jflesch/pyocr/issues/52
-    for test in $disabledTests; do
-      file="''${test%%:*}"
-      fun="''${test#*:}"
-      echo "import pytest" >> "tests/tests_$file.py"
-      echo "$fun = pytest.mark.skip($fun)" >> "tests/tests_$file.py"
-    done
   '';
 
-  disabledTests = [
-    "cuneiform:TestTxt.test_basic"
-    "cuneiform:TestTxt.test_european"
-    "cuneiform:TestTxt.test_french"
-    "cuneiform:TestWordBox.test_basic"
-    "cuneiform:TestWordBox.test_european"
-    "cuneiform:TestWordBox.test_french"
-    "libtesseract:TestBasicDoc.test_basic"
-    "libtesseract:TestDigitLineBox.test_digits"
-    "libtesseract:TestLineBox.test_japanese"
-    "libtesseract:TestTxt.test_japanese"
-    "libtesseract:TestWordBox.test_japanese"
-    "libtesseract:TestTxt.test_multi"
-    "tesseract:TestTxt.test_multi"
-    "tesseract:TestDigitLineBox.test_digits"
-    "tesseract:TestTxt.test_japanese"
-  ];
-
   propagatedBuildInputs = [ pillow six ];
   checkInputs = [ pytest tox ];
-  checkPhase = "pytest";
+  checkPhase = pytest.runTests {
+    # Disable specific tests that are probably failing because of this issue:
+    # https://github.com/jflesch/pyocr/issues/52
+    disabledTestIds = [
+      "cuneiform:TestTxt.test_basic"
+      "cuneiform:TestTxt.test_european"
+      "cuneiform:TestTxt.test_french"
+      "cuneiform:TestWordBox.test_basic"
+      "cuneiform:TestWordBox.test_european"
+      "cuneiform:TestWordBox.test_french"
+      "libtesseract:TestBasicDoc.test_basic"
+      "libtesseract:TestDigitLineBox.test_digits"
+      "libtesseract:TestLineBox.test_japanese"
+      "libtesseract:TestTxt.test_japanese"
+      "libtesseract:TestWordBox.test_japanese"
+      "libtesseract:TestTxt.test_multi"
+      "tesseract:TestTxt.test_multi"
+      "tesseract:TestDigitLineBox.test_digits"
+      "tesseract:TestTxt.test_japanese"
+    ];
+  };
 
   meta = {
     inherit (src.meta) homepage;
diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index d6b966b6df3c..10f74060cf0e 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -39,14 +39,7 @@ let
     "test_fallback_default_verify_paths"
   ] ++ (optionals (hasPrefix "libressl" openssl.meta.name) failingLibresslTests);
 
-  # Compose the final string expression, including the "-k" and the single quotes.
-  testExpression = optionalString (disabledTests != [])
-    "-k 'not ${concatStringsSep " and not " disabledTests}'";
-
-in
-
-
-buildPythonPackage rec {
+in buildPythonPackage rec {
   pname = "pyOpenSSL";
   version = "18.0.0";
 
@@ -57,12 +50,10 @@ buildPythonPackage rec {
 
   outputs = [ "out" "dev" ];
 
-  checkPhase = ''
-    runHook preCheck
-    export LANG="en_US.UTF-8"
-    py.test tests ${testExpression}
-    runHook postCheck
-  '';
+  checkPhase = pytest.runTests {
+    variables.LANG = "en_US.UTF-8";
+    inherit disabledTests;
+  };
 
   # Seems to fail unpredictably on Darwin. See http://hydra.nixos.org/build/49877419/nixlog/1
   # for one example, but I've also seen ContextTests.test_set_verify_callback_exception fail.
diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 71243ef6f76e..8db7b0996b64 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -20,14 +20,17 @@ buildPythonPackage rec {
   buildInputs = [ zeromq ];
   propagatedBuildInputs = [ py ];
 
-  # test_socket.py seems to be hanging
-  # others fail
-  checkPhase = ''
-    py.test $out/${python.sitePackages}/zmq/ -k "not test_socket \
-      and not test_current \
-      and not test_instance \
-      and not test_callable_check \
-      and not test_on_recv_basic \
-      and not test_on_recv_wake"
-  '';
+  checkPhase = pytest.runTests {
+    targets = [ "$out/${python.sitePackages}/zmq/" ];
+    # test_socket.py seems to be hanging
+    # others fail
+    disabledTests = [
+      "test_socket"
+      "test_current"
+      "test_instance"
+      "test_callable_check"
+      "test_on_recv_basic"
+      "test_on_recv_wake"
+    ];
+  };
 }
diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index 42d825660737..517949d755e7 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -22,17 +22,20 @@ buildPythonPackage rec {
     export LANG="en_US.UTF-8";
   '';
 
-  patchPhase = let
+  postPatch = let
     libc = if stdenv.isDarwin then "libc.dylib" else "libc.so.6";
   in ''
     sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${geos}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}'])|" shapely/geos.py
     sed -i "s|free = load_dll('c').free|free = load_dll('c', fallbacks=['${stdenv.cc.libc}/lib/${libc}']).free|" shapely/geos.py
   '';
 
-  # Disable the tests that improperly try to use the built extensions
-  checkPhase = ''
-    py.test -k 'not test_vectorized and not test_fallbacks' tests
-  '';
+  checkPhase = pytest.runTests {
+    targets = [ "tests" ];
+    disabledTests = [
+      "test_vectorized"
+      "test_fallbacks"
+    ];
+  };
 
   meta = with stdenv.lib; {
     description = "Geometric objects, predicates, and operations";
diff --git a/pkgs/development/python-modules/toolz/default.nix b/pkgs/development/python-modules/toolz/default.nix
index 974e3a43bc7c..60421d26a74a 100644
--- a/pkgs/development/python-modules/toolz/default.nix
+++ b/pkgs/development/python-modules/toolz/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, nose
+, pytest
 }:
 
 buildPythonPackage rec{
@@ -13,13 +13,8 @@ buildPythonPackage rec{
     sha256 = "929f0a7ea7f61c178bd951bdae93920515d3fbdbafc8e6caf82d752b9b3b31c9";
   };
 
-  checkInputs = [ nose ];
-
-  checkPhase = ''
-    # https://github.com/pytoolz/toolz/issues/357
-    rm toolz/tests/test_serialization.py
-    nosetests toolz/tests
-  '';
+  checkInputs = [ pytest ];
+  checkPhase = pytest.runTests {};
 
   meta = with lib; {
     homepage = https://github.com/pytoolz/toolz;
diff --git a/pkgs/development/python-modules/traitlets/default.nix b/pkgs/development/python-modules/traitlets/default.nix
index 0f18c6693869..2300bf9cd901 100644
--- a/pkgs/development/python-modules/traitlets/default.nix
+++ b/pkgs/development/python-modules/traitlets/default.nix
@@ -23,11 +23,9 @@ buildPythonPackage rec {
   checkInputs = [ glibcLocales pytest mock ];
   propagatedBuildInputs = [ ipython_genutils decorator six ] ++ lib.optional (pythonOlder "3.4") enum34;
 
-  checkPhase = ''
-    LC_ALL="en_US.UTF-8" py.test
-  '';
-
-#   doCheck = false;
+  checkPhase = pytest.runTests {
+    variables.LC_ALL = "en_US.UTF-8";
+  };
 
   meta = {
     description = "Traitlets Python config system";
diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index 215f39da30b4..ce9d7156c9e2 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -25,9 +25,16 @@ buildPythonPackage rec {
 
   checkInputs = [ pytest pyopenssl trustme jedi pylint ];
   # It appears that the build sandbox doesn't include /etc/services, and these tests try to use it.
-  checkPhase = ''
-    HOME="$(mktemp -d)" py.test -k 'not test_getnameinfo and not test_SocketType_resolve and not test_getprotobyname and not test_waitpid'
-  '';
+  checkPhase = pytest.runTests {
+    variables.HOME = "$(mktemp -d)";
+    disabledTests = [
+      "test_getnameinfo"
+      "test_SocketType_resolve"
+      "test_getprotobyname"
+      "test_waitpid"
+    ];
+  };
+
   propagatedBuildInputs = [
     attrs
     sortedcontainers
