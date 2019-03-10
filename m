From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: build and run tests
Date: Sun, 10 Mar 2019 06:30:36 +0000
Message-ID: <57220.patch.bcec9e68393f@nixpkgs.nixlore.dev>
In-Reply-To: <57220@nixpkgs.nixlore.dev>
References: <57220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57220/commits/bcec9e68393f8e9d7ab30e8783bd1be3fbf42ad0
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to catch possible misconfiguration and regressions for the
folly package by running folly's test suite.
---
 pkgs/development/libraries/folly/default.nix  |  19 ++-
 .../folly/disable-tests-x86_64-linux.patch    | 126 ++++++++++++++++++
 2 files changed, 143 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/folly/disable-tests-x86_64-linux.patch

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 37be3c01d937..7dce6cdedd5c 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
-, google-gflags, libiberty, openssl }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, boost, libevent, double-conversion, glog
+, google-gflags, gtest, libiberty, openssl }:
 
 stdenv.mkDerivation rec {
   name = "folly-${version}";
@@ -25,8 +25,23 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  patches = [ ./disable-tests-x86_64-linux.patch ];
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
diff --git a/pkgs/development/libraries/folly/disable-tests-x86_64-linux.patch b/pkgs/development/libraries/folly/disable-tests-x86_64-linux.patch
new file mode 100644
index 000000000000..ab9a62f8367d
--- /dev/null
+++ b/pkgs/development/libraries/folly/disable-tests-x86_64-linux.patch
@@ -0,0 +1,126 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -582,9 +582,9 @@ if (BUILD_TESTS)
+       TEST DelayedDestructionTest SOURCES DelayedDestructionTest.cpp
+       TEST DelayedDestructionBaseTest SOURCES DelayedDestructionBaseTest.cpp
+       TEST DestructorCheckTest SOURCES DestructorCheckTest.cpp
+-      TEST EventBaseTest SOURCES EventBaseTest.cpp
++      TEST EventBaseTest BROKEN SOURCES EventBaseTest.cpp
+       TEST EventBaseLocalTest SOURCES EventBaseLocalTest.cpp
+-      TEST HHWheelTimerTest SOURCES HHWheelTimerTest.cpp
++      TEST HHWheelTimerTest BROKEN SOURCES HHWheelTimerTest.cpp
+       TEST HHWheelTimerSlowTests SLOW
+         SOURCES HHWheelTimerSlowTests.cpp
+       TEST NotificationQueueTest SOURCES NotificationQueueTest.cpp
+--- a/folly/executors/test/ThreadPoolExecutorTest.cpp
++++ b/folly/executors/test/ThreadPoolExecutorTest.cpp
+@@ -285,7 +285,7 @@ static void expiration() {
+   EXPECT_EQ(1, expireCbCount);
+ }
+
+-TEST(ThreadPoolExecutorTest, CPUExpiration) {
++TEST(ThreadPoolExecutorTest, DISABLED_CPUExpiration) {
+   expiration<CPUThreadPoolExecutor>();
+ }
+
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
+--- a/folly/experimental/test/TestUtilTest.cpp
++++ b/folly/experimental/test/TestUtilTest.cpp
+@@ -182,7 +182,7 @@ TEST(PCREPatternMatch, Simple) {
+   EXPECT_NO_PCRE_MATCH(".*ac.*", "gabca");
+ }
+
+-TEST(CaptureFD, GlogPatterns) {
++TEST(CaptureFD, DISABLED_GlogPatterns) {
+   CaptureFD err(fileno(stderr));
+   LOG(INFO) << "All is well";
+   EXPECT_NO_PCRE_MATCH(glogErrOrWarnPattern(), err.readIncremental());
+@@ -202,7 +202,7 @@ TEST(CaptureFD, GlogPatterns) {
+   }
+ }
+
+-TEST(CaptureFD, ChunkCob) {
++TEST(CaptureFD, DISABLED_ChunkCob) {
+   std::vector<std::string> chunks;
+   {
+     CaptureFD err(fileno(stderr), [&](StringPiece p) {
+--- a/folly/fibers/test/FibersTest.cpp
++++ b/folly/fibers/test/FibersTest.cpp
+@@ -108,7 +108,7 @@ TEST(FiberManager, batonTimedWaitPost) {
+   loopController.loop(std::move(loopFunc));
+ }
+
+-TEST(FiberManager, batonTimedWaitTimeoutEvb) {
++TEST(FiberManager, DISABLED_batonTimedWaitTimeoutEvb) {
+   size_t tasksComplete = 0;
+
+   folly::EventBase evb;
+@@ -147,7 +147,7 @@ TEST(FiberManager, batonTimedWaitTimeoutEvb) {
+   EXPECT_EQ(2, tasksComplete);
+ }
+
+-TEST(FiberManager, batonTimedWaitPostEvb) {
++TEST(FiberManager, DISABLED_batonTimedWaitPostEvb) {
+   size_t tasksComplete = 0;
+
+   folly::EventBase evb;
+--- a/folly/futures/test/RetryingTest.cpp
++++ b/folly/futures/test/RetryingTest.cpp
+@@ -133,7 +133,7 @@ TEST(RetryingTest, policy_basic) {
+   EXPECT_EQ(2, r.value());
+ }
+
+-TEST(RetryingTest, policy_capped_jittered_exponential_backoff) {
++TEST(RetryingTest, DISABLED_policy_capped_jittered_exponential_backoff) {
+   multiAttemptExpectDurationWithin(5, milliseconds(200), milliseconds(400), [] {
+     using ms = milliseconds;
+     auto r = futures::retrying(
+--- a/folly/futures/test/WaitTest.cpp
++++ b/folly/futures/test/WaitTest.cpp
+@@ -272,7 +272,7 @@ TEST(Wait, waitWithDuration) {
+   }
+ }
+
+-TEST(Wait, multipleWait) {
++TEST(Wait, DISABLED_multipleWait) {
+   folly::TestExecutor executor(1);
+   auto f = futures::sleep(milliseconds(100)).via(&executor);
+   for (size_t i = 0; i < 5; ++i) {
+--- a/folly/io/async/test/AsyncUDPSocketTest.cpp
++++ b/folly/io/async/test/AsyncUDPSocketTest.cpp
+@@ -399,7 +399,7 @@ TEST_F(AsyncSocketIntegrationTest, PingPong) {
+   ASSERT_GT(pingClient->pongRecvd(), 0);
+ }
+
+-TEST_F(AsyncSocketIntegrationTest, ConnectedPingPong) {
++TEST_F(AsyncSocketIntegrationTest, DISABLED_ConnectedPingPong) {
+   server->setChangePortForWrites(false);
+   startServer();
+   auto pingClient = performPingPongTest(server->address(), false);
+--- a/folly/logging/test/AsyncFileWriterTest.cpp
++++ b/folly/logging/test/AsyncFileWriterTest.cpp
+@@ -621,7 +621,7 @@ TEST(AsyncFileWriter, discard) {
+  * Test that AsyncFileWriter operates correctly after a fork() in both the
+  * parent and child processes.
+  */
+-TEST(AsyncFileWriter, fork) {
++TEST(AsyncFileWriter, DISABLED_fork) {
+ #if FOLLY_HAVE_PTHREAD_ATFORK
+   TemporaryFile tmpFile{"logging_test"};
