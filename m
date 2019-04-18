From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] folly: build and run tests
Date: Thu, 18 Apr 2019 16:39:08 +0000
Message-ID: <59846.patch.0f0600f108da@nixpkgs.nixlore.dev>
In-Reply-To: <59846@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846/commits/0f0600f108da01e0ff340e6eb0594f635e60c365
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to catch possible misconfiguration and regressions for the
folly package by running folly's test suite.
---
 pkgs/development/libraries/folly/default.nix  | 34 ++++++++-
 .../libraries/folly/disable-tests.nix         | 72 +++++++++++++++++++
 .../libraries/folly/nixos-test-paths.patch    | 19 +++++
 3 files changed, 122 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/folly/disable-tests.nix
 create mode 100644 pkgs/development/libraries/folly/nixos-test-paths.patch

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index d2f66ad55f0d..9365c540c3e3 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -1,7 +1,9 @@
-{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
-, google-gflags, libiberty, openssl }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, boost, libevent, double-conversion, glog
+, google-gflags, gtest, libiberty, openssl }:
 
-stdenv.mkDerivation rec {
+let
+  disableTests = import ./disable-tests.nix { inherit (stdenv) lib; };
+in stdenv.mkDerivation rec {
   name = "folly-${version}";
   version = "2019.04.22.00";
 
@@ -25,8 +27,34 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  patches = [ ./nixos-test-paths.patch ];
+  postPatch = disableTests {
+    "EventBaseTest" = true;
+    "HHWheelTimerTest" = true;
+    "folly/executors/test/ThreadPoolExecutorTest.cpp" = [ "CPUExpiration" ];
+    "folly/experimental/test/TestUtilTest.cpp" = [ "ChunkCob" "GlogPatterns" ];
+    "folly/fibers/test/FibersTest.cpp" = [ "batonTimedWaitPostEvb" "batonTimedWaitTimeoutEvb" ];
+    "folly/futures/test/RetryingTest.cpp" = [ "policy_capped_jittered_exponential_backoff" ];
+    "folly/futures/test/WaitTest.cpp" = [ "multipleWait" ];
+    "folly/io/async/test/AsyncUDPSocketTest.cpp" = [ "ConnectedPingPong" ];
+    "folly/logging/test/AsyncFileWriterTest.cpp" = [ "fork" ];
+  };
+
+  cmakeFlags = [
+    "-DBUILD_TESTS:BOOL=ON"
+    "-DUSE_CMAKE_GOOGLE_TEST_INTEGRATION:BOOL=ON"
+  ];
+  CXXFLAGS = [
+    "-Wno-error=maybe-uninitialized"
+    "-Wno-error=stringop-overflow"
+  ];
+
   enableParallelBuilding = true;
 
+  checkInputs = [ gtest ];
+  checkTarget = "test";
+  doCheck = true;
+
   meta = with stdenv.lib; {
     description = "An open-source C++ library developed and used at Facebook";
     homepage = https://github.com/facebook/folly;
diff --git a/pkgs/development/libraries/folly/disable-tests.nix b/pkgs/development/libraries/folly/disable-tests.nix
new file mode 100644
index 000000000000..b978b13718f0
--- /dev/null
+++ b/pkgs/development/libraries/folly/disable-tests.nix
@@ -0,0 +1,72 @@
+{ lib }:
+
+let
+  /* Disable one or more of folly's tests.
+
+     Type: disableTests :: AttrSet (Either Bool String) -> String
+
+     disableTests returns a script which patches folly's source code.
+
+     To disable a single test, give a pair of file name (key) and a the test's
+     name (wrapped in a list) (value):
+       disableTests { "path/to/suite.cpp" = [ "name_of_test" ]; }
+
+     To disable a suite of tests, give a pair of the test suite's name (as
+     specified in CMakeLists.txt) (key) and true (value):
+       disableTests { "name_of_suite" = true; }
+  */
+  disableTests = testsToDisable:
+    lib.concatStringsSep "\n" (lib.concatLists (lib.mapAttrsToList
+      (suite: value:
+        if builtins.isBool value
+        then
+          lib.optionals value [ (disableTestSuite suite) ]
+        else
+          assert assertMsg (builtins.isList value)
+            "value for ${suite} should be a list or a boolean; got a ${builtins.typeOf value}";
+            map (testName: disableOneTest suite testName) value)
+      testsToDisable));
+
+  /* Type: disableOneTest :: String -> String -> String
+  */
+  disableOneTest = path: testName:
+    let
+      original = ", ${testName}) {";
+      replacement = ", DISABLED_${testName}) {";
+    in
+      "substituteInPlace ${escapeShellArg path} --replace ${escapeShellArg original} ${escapeShellArg replacement}";
+
+  /* Type: disableTestSuite :: String -> String
+  */
+  disableTestSuite = suite:
+    let
+      original = "TEST ${suite}";
+      replacement = "TEST ${suite} BROKEN";
+    in
+      "substituteInPlace CMakeLists.txt --replace ${escapeShellArg original} ${escapeShellArg replacement}";
+
+  checkDisableTests = x:
+    assert disableOneTest "file"  "test"
+      == "substituteInPlace 'file' --replace ', test) {' ', DISABLED_test) {'";
+    assert disableOneTest "file with spaces"  "test"
+      == "substituteInPlace 'file with spaces' --replace ', test) {' ', DISABLED_test) {'";
+
+    assert disableTestSuite "suite"
+      == "substituteInPlace CMakeLists.txt --replace 'TEST suite' 'TEST suite BROKEN'";
+
+    assert disableTests {} == "";
+    assert disableTests { "file" = []; } == "";
+    assert disableTests { "file" = [ "test" ]; }
+      == disableOneTest "file" "test";
+    assert disableTests { "file" = [ "testA" "testB" ]; }
+      == "${disableOneTest "file" "testA"}\n${disableOneTest "file" "testB"}";
+    assert disableTests { "fileA" = [ "testA" ]; "fileB" = [ "testB" ]; }
+      == "${disableOneTest "fileA" "testA"}\n${disableOneTest "fileB" "testB"}";
+    assert disableTests { "mysuite" = true; } == disableTestSuite "mysuite";
+    assert disableTests { "mysuite" = false; } == "";
+    x;
+
+  assertMsg = lib.assertMsg;
+  escapeShellArg = lib.escapeShellArg;
+
+in checkDisableTests disableTests
diff --git a/pkgs/development/libraries/folly/nixos-test-paths.patch b/pkgs/development/libraries/folly/nixos-test-paths.patch
new file mode 100644
index 000000000000..dfa8c744b668
--- /dev/null
+++ b/pkgs/development/libraries/folly/nixos-test-paths.patch
@@ -0,0 +1,19 @@
+--- a/folly/experimental/io/test/FsUtilTest.cpp
++++ b/folly/experimental/io/test/FsUtilTest.cpp
+@@ -50,10 +50,10 @@ TEST(Simple, Path) {
+ }
+
+ TEST(Simple, CanonicalizeParent) {
+-  path a("/usr/bin/tail");
+-  path b("/usr/lib/../bin/tail");
+-  path c("/usr/bin/DOES_NOT_EXIST_ASDF");
+-  path d("/usr/lib/../bin/DOES_NOT_EXIST_ASDF");
++  path a("/var/empty");
++  path b("/var/log/../empty");
++  path c("/var/empty/DOES_NOT_EXIST_ASDF");
++  path d("/var/log/../empty/DOES_NOT_EXIST_ASDF");
+
+   EXPECT_EQ(a, canonical(a));
+   EXPECT_EQ(a, canonical_parent(b));
+
+
