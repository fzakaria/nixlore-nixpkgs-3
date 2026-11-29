From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dragonflydb: 2.1.0 -> 2.2.1
Date: Sun, 29 Nov 2026 18:16:07 +0000
Message-ID: <595159.patch.df578858b0d4@nixpkgs.nixlore.dev>
In-Reply-To: <595159@nixpkgs.nixlore.dev>
References: <595159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595159/commits/df578858b0d434f850b2b2ee4e3825286a7a75ac
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dr/dragonflydb/bound-negative-count.patch | 230 ------------------
 .../dr/dragonflydb/external-libs.patch        |   4 +-
 .../dr/dragonflydb/helio-third-party.patch    |  78 ++----
 pkgs/by-name/dr/dragonflydb/package.nix       |  60 +----
 4 files changed, 36 insertions(+), 336 deletions(-)
 delete mode 100644 pkgs/by-name/dr/dragonflydb/bound-negative-count.patch

diff --git a/pkgs/by-name/dr/dragonflydb/bound-negative-count.patch b/pkgs/by-name/dr/dragonflydb/bound-negative-count.patch
deleted file mode 100644
index 53ac699f872d..000000000000
--- a/pkgs/by-name/dr/dragonflydb/bound-negative-count.patch
+++ /dev/null
@@ -1,230 +0,0 @@
-From 88a198402cb24e6ea3e07f22ebbe4392ba39bb1b Mon Sep 17 00:00:00 2001
-From: Josip Stanesic <josip.stanei@gmail.com>
-Date: Fri, 20 Nov 2026 07:00:36 +0100
-Subject: [PATCH] fix(server): bound negative COUNT in
- HRANDFIELD/ZRANDMEMBER/SRANDMEMBER
-
-A negative COUNT (with-duplicates mode) sized an allocation/result directly from
-its magnitude with no upper bound, so a tiny command against a one-element
-collection could force a multi-GB allocation and OOM the instance. The MPOP
-COUNT bound from #8130 was never applied to the RAND family.
-
-- Reject |COUNT| above a compile-time constant kMaxRandCount (64K) in all three
-  commands; the positive/unique path stays clamped to the collection size.
-- Fix abs()/std::abs() on a 32-bit INT_MIN (signed-overflow UB) in the
-  HRANDFIELD listpack and ZRANDMEMBER paths via int64 widening (the SRANDMEMBER
-  path already did this).
-- Add a regression test per family: over-limit negative -> error, INT_MIN ->
-  error (not crash), at-limit allowed, positive still clamped to size.
-
-Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
----
- src/server/family_utils.h      |  6 ++++++
- src/server/hset_family.cc      |  8 +++++++-
- src/server/hset_family_test.cc | 24 ++++++++++++++++++++++++
- src/server/set_family.cc       |  5 +++++
- src/server/set_family_test.cc  | 18 ++++++++++++++++++
- src/server/zset_family.cc      |  8 +++++++-
- src/server/zset_family_test.cc | 19 +++++++++++++++++++
- 7 files changed, 86 insertions(+), 2 deletions(-)
-
-diff --git a/src/server/family_utils.h b/src/server/family_utils.h
-index 9c8306043497..44b7a12f2ec7 100644
---- a/src/server/family_utils.h
-+++ b/src/server/family_utils.h
-@@ -30,6 +30,12 @@ typedef struct streamCG streamCG;
- 
- namespace dfly {
- 
-+// Upper bound on a negative COUNT (with-duplicates mode) for the RAND-family commands
-+// (HRANDFIELD/ZRANDMEMBER/SRANDMEMBER). The magnitude otherwise sizes an allocation directly, so
-+// an unbounded value is a memory-amplification DoS; 64K selections is well beyond any reasonable
-+// use. Larger magnitudes are rejected with an error.
-+inline constexpr uint64_t kMaxRandCount = 1ULL << 16;
-+
- struct ExpiryOption {
-   ExpT type = ExpT::EX;
-   std::optional<int64_t> value;
-diff --git a/src/server/hset_family.cc b/src/server/hset_family.cc
-index e199450e79f5..09a00c07c754 100644
---- a/src/server/hset_family.cc
-+++ b/src/server/hset_family.cc
-@@ -1496,6 +1496,10 @@ void CmdHRandField(CmdArgParser parser, CommandContext* cmd_cntx) {
-   if (!parser.Finalize())
-     return rb->SendError(parser.TakeError().MakeReply());
- 
-+  if (count < 0 && static_cast<uint64_t>(-static_cast<int64_t>(count)) > kMaxRandCount) {
-+    return rb->SendError(absl::StrCat("COUNT magnitude exceeds the maximum of ", kMaxRandCount));
-+  }
-+
-   auto cb = [&](Transaction* t, EngineShard* shard) -> OpResult<StringVec> {
-     auto& db_slice = t->GetDbSlice(shard->shard_id());
-     DbContext db_context = t->GetDbContext();
-@@ -1550,7 +1554,9 @@ void CmdHRandField(CmdArgParser parser, CommandContext* cmd_cntx) {
-         lpRandomPair(lp, hlen, &key, NULL);
-         StrVecEmplaceBack(str_vec, key);
-       } else {
--        size_t actual_count = (count >= 0) ? std::min(size_t(count), hlen) : abs(count);
-+        // Widen before negating: abs(count) on INT32_MIN is signed-overflow UB.
-+        size_t actual_count =
-+            (count >= 0) ? std::min(size_t(count), hlen) : size_t(-int64_t(count));
-         std::unique_ptr<listpackEntry[]> keys = nullptr, vals = nullptr;
-         keys = std::make_unique<listpackEntry[]>(actual_count);
-         if (with_values)
-diff --git a/src/server/hset_family_test.cc b/src/server/hset_family_test.cc
-index 190eb5129569..faebb5a8e5f1 100644
---- a/src/server/hset_family_test.cc
-+++ b/src/server/hset_family_test.cc
-@@ -17,6 +17,7 @@ extern "C" {
- #include "base/logging.h"
- #include "core/detail/gen_utils.h"
- #include "facade/facade_test.h"
-+#include "server/family_utils.h"
- #include "server/test_utils.h"
- 
- using namespace testing;
-@@ -1101,6 +1102,29 @@ TEST_F(HSetFamilyTest, HGetExErrors) {
-   EXPECT_THAT(Run({"HGETEX", "strkey", "FIELDS", "1", "f"}), ErrArg("WRONGTYPE"));
- }
- 
-+TEST_F(HSetFamilyTest, HRandFieldNegativeCountBound) {
-+  // Regression: a negative COUNT (with-duplicates) must not size an allocation by its unbounded
-+  // magnitude. Magnitudes above kMaxRandCount are rejected at parse time, before any allocation;
-+  // valid magnitudes and positive counts are unaffected.
-+  Run({"HSET", "k", "a", "0"});
-+
-+  // Over the bound -> rejected (no allocation, no OOM).
-+  EXPECT_THAT(Run({"hrandfield", "k", "-200000000"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"hrandfield", "k", "-" + std::to_string(dfly::kMaxRandCount + 1)}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  // INT32_MIN previously hit abs() signed-overflow UB; now rejected, never a crash.
-+  EXPECT_THAT(Run({"hrandfield", "k", "-2147483648"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  // At the bound -> allowed (duplicates).
-+  EXPECT_THAT(Run({"hrandfield", "k", "-" + std::to_string(dfly::kMaxRandCount)}).GetVec(),
-+              SizeIs(dfly::kMaxRandCount));
-+  // A small negative COUNT still returns duplicates.
-+  EXPECT_THAT(Run({"hrandfield", "k", "-4"}).GetVec(), ElementsAre("a", "a", "a", "a"));
-+  // Positive COUNT stays clamped to the hash size and is never rejected.
-+  EXPECT_THAT(Run({"hrandfield", "k", "1000000"}).GetVec(), ElementsAre("a"));
-+}
-+
- TEST_F(HSetFamilyTest, RandomFieldAllExpired) {
-   TEST_current_time_ms = kMemberExpiryBase * 1000;
-   for (int i = 0; i < 10; ++i) {
-diff --git a/src/server/set_family.cc b/src/server/set_family.cc
-index 80131598fb44..7d83311e37eb 100644
---- a/src/server/set_family.cc
-+++ b/src/server/set_family.cc
-@@ -1377,6 +1377,11 @@ void CmdSRandMember(CmdArgParser parser, CommandContext* cmd_cntx) {
-   if (!parser.Finalize())
-     return cmd_cntx->SendError(parser.TakeError().MakeReply());
- 
-+  if (count < 0 && static_cast<uint64_t>(-static_cast<int64_t>(count)) > kMaxRandCount) {
-+    return cmd_cntx->SendError(
-+        absl::StrCat("COUNT magnitude exceeds the maximum of ", kMaxRandCount));
-+  }
-+
-   cmn::BackedArguments vals;
-   auto cb = [&](Transaction* t, EngineShard* shard) {
-     return OpRandMember(t->GetOpArgs(shard), key, count, &vals);
-diff --git a/src/server/set_family_test.cc b/src/server/set_family_test.cc
-index 3551a2fddc06..0b29066c7c80 100644
---- a/src/server/set_family_test.cc
-+++ b/src/server/set_family_test.cc
-@@ -9,6 +9,7 @@
- #include "base/logging.h"
- #include "core/oah_set.h"
- #include "facade/facade_test.h"
-+#include "server/family_utils.h"
- #include "server/test_utils.h"
- 
- extern "C" {
-@@ -226,6 +227,23 @@ TEST_F(SetFamilyTest, SRandMemberRestoredEmptySet) {
-   EXPECT_THAT(Run({"srandmember", "es"}), ArgType(RespExpr::NIL));
- }
- 
-+TEST_F(SetFamilyTest, SRandMemberNegativeCountBound) {
-+  // Regression: an unbounded negative COUNT must not drive the result allocation.
-+  Run({"SADD", "s", "a"});
-+
-+  EXPECT_THAT(Run({"srandmember", "s", "-200000000"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"srandmember", "s", "-" + std::to_string(dfly::kMaxRandCount + 1)}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"srandmember", "s", "-2147483648"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"srandmember", "s", "-" + std::to_string(dfly::kMaxRandCount)}).GetVec(),
-+              SizeIs(dfly::kMaxRandCount));
-+  EXPECT_THAT(Run({"srandmember", "s", "-4"}).GetVec(), ElementsAre("a", "a", "a", "a"));
-+  // Positive COUNT stays clamped to the set size.
-+  EXPECT_THAT(Run({"srandmember", "s", "1000000"}).GetVec(), ElementsAre("a"));
-+}
-+
- TEST_F(SetFamilyTest, SRandMember) {
-   // Test IntSet
-   Run({"sadd", "x", "1", "2", "3"});
-diff --git a/src/server/zset_family.cc b/src/server/zset_family.cc
-index 8ab515585db2..96a6032d3417 100644
---- a/src/server/zset_family.cc
-+++ b/src/server/zset_family.cc
-@@ -1515,7 +1515,9 @@ OpResult<ScoredArray> OpRandMember(int count, const ZSetFamily::RangeParams& par
- 
-   const std::size_t size = pv.Size();
-   const std::size_t picks_count =
--      count >= 0 ? std::min(static_cast<std::size_t>(count), size) : std::abs(count);
-+      // Widen before negating: std::abs(count) on INT_MIN is signed-overflow UB.
-+      count >= 0 ? std::min(static_cast<std::size_t>(count), size)
-+                 : static_cast<std::size_t>(-static_cast<std::int64_t>(count));
- 
-   ScoredArray result{picks_count};
-   std::unique_ptr<PicksGenerator> generator =
-@@ -2694,6 +2696,10 @@ void CmdZRandMember(CmdArgParser parser, CommandContext* cmd_cntx) {
- 
-   RETURN_ON_PARSE_ERROR(parser, cmd_cntx);
- 
-+  if (count < 0 && static_cast<uint64_t>(-static_cast<int64_t>(count)) > kMaxRandCount) {
-+    return rb->SendError(absl::StrCat("COUNT magnitude exceeds the maximum of ", kMaxRandCount));
-+  }
-+
-   const auto cb = [&](Transaction* t, EngineShard* shard) {
-     return OpRandMember(count, params, t->GetOpArgs(shard), key);
-   };
-diff --git a/src/server/zset_family_test.cc b/src/server/zset_family_test.cc
-index 9b0166132d81..294cd175b03f 100644
---- a/src/server/zset_family_test.cc
-+++ b/src/server/zset_family_test.cc
-@@ -9,6 +9,7 @@
- #include "base/gtest.h"
- #include "base/logging.h"
- #include "facade/facade_test.h"
-+#include "server/family_utils.h"
- #include "server/test_utils.h"
- 
- using namespace testing;
-@@ -241,6 +242,24 @@ TEST_F(ZSetFamilyTest, ZRem) {
-   EXPECT_THAT(Run({"zrange", "x", "(-inf", "(+inf", "byscore"}), RespElementsAre("a"));
- }
- 
-+TEST_F(ZSetFamilyTest, ZRandMemberNegativeCountBound) {
-+  // Regression: an unbounded negative COUNT must not drive the result allocation.
-+  Run({"ZADD", "z", "1", "a"});
-+
-+  EXPECT_THAT(Run({"zrandmember", "z", "-200000000"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"zrandmember", "z", "-" + std::to_string(dfly::kMaxRandCount + 1)}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  // INT_MIN previously hit std::abs() signed-overflow UB; now rejected, never a crash.
-+  EXPECT_THAT(Run({"zrandmember", "z", "-2147483648"}),
-+              ErrArg("COUNT magnitude exceeds the maximum"));
-+  EXPECT_THAT(Run({"zrandmember", "z", "-" + std::to_string(dfly::kMaxRandCount)}).GetVec(),
-+              SizeIs(dfly::kMaxRandCount));
-+  EXPECT_THAT(Run({"zrandmember", "z", "-4"}).GetVec(), ElementsAre("a", "a", "a", "a"));
-+  // Positive COUNT stays clamped to the set size.
-+  EXPECT_THAT(Run({"zrandmember", "z", "1000000"}).GetVec(), ElementsAre("a"));
-+}
-+
- TEST_F(ZSetFamilyTest, ZRandMember) {
-   auto resp = Run({"ZAdd", "x", "1", "a", "2", "b", "3", "c"});
-   EXPECT_THAT(resp, IntArg(3));
diff --git a/pkgs/by-name/dr/dragonflydb/external-libs.patch b/pkgs/by-name/dr/dragonflydb/external-libs.patch
index ce2bcc68ae80..888894bf6562 100644
--- a/pkgs/by-name/dr/dragonflydb/external-libs.patch
+++ b/pkgs/by-name/dr/dragonflydb/external-libs.patch
@@ -1,12 +1,12 @@
 diff --git a/src/external_libs.cmake b/src/external_libs.cmake
-index 13d3079..9e67a52 100644
+index 2db440f..9e67a52 100644
 --- a/src/external_libs.cmake
 +++ b/src/external_libs.cmake
 @@ -1,7 +1,6 @@
  add_third_party(
    lua
 -  GIT_REPOSITORY https://github.com/dragonflydb/lua
--  GIT_TAG Dragonfly-5.4.6a
+-  GIT_TAG Dragonfly-5.4.9
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/lua/. <SOURCE_DIR>
    CONFIGURE_COMMAND echo
    BUILD_IN_SOURCE 1
diff --git a/pkgs/by-name/dr/dragonflydb/helio-third-party.patch b/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
index bc8751b23d87..24a2cc51bb2a 100644
--- a/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
+++ b/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
@@ -1,8 +1,8 @@
 diff --git a/helio/cmake/third_party.cmake b/helio/cmake/third_party.cmake
-index 050b6b0..471ea05 100644
+index ebfe599..dfb5fac 100644
 --- a/helio/cmake/third_party.cmake
 +++ b/helio/cmake/third_party.cmake
-@@ -233,10 +233,9 @@ set(GTEST_ARCHIVE_URL "https://github.com/google/googletest/archive/v${GTEST_VER
+@@ -282,10 +282,9 @@ set(GTEST_ARCHIVE_URL "https://github.com/google/googletest/archive/v${GTEST_VER
  set(GTEST_TARBALL "${CMAKE_BINARY_DIR}/googletest-${GTEST_VERSION}.tar.gz")
  
  # Fetch googletest with retry policy (with archive URL fallback).
@@ -14,7 +14,7 @@ index 050b6b0..471ea05 100644
  )
  
  FetchContent_GetProperties(gtest)
-@@ -248,11 +247,10 @@ endif ()
+@@ -297,11 +296,10 @@ endif ()
  # Fetch benchmark with retry policy
  set(BENCHMARK_URL https://github.com/google/benchmark/archive/v1.9.5.tar.gz)
  set(BENCHMARK_TARBALL "${CMAKE_BINARY_DIR}/benchmark-1.9.5.tar.gz")
@@ -27,33 +27,20 @@ index 050b6b0..471ea05 100644
  )
  
  FetchContent_GetProperties(benchmark)
-@@ -271,11 +269,10 @@ endif ()
+@@ -324,11 +322,10 @@ endif ()
  # Fetch abseil with retry policy
- set(ABSEIL_URL https://github.com/abseil/abseil-cpp/releases/download/20250512.1/abseil-cpp-20250512.1.tar.gz)
- set(ABSEIL_TARBALL "${CMAKE_BINARY_DIR}/abseil-cpp-20250512.1.tar.gz")
+ set(ABSEIL_URL https://github.com/abseil/abseil-cpp/releases/download/20260817.0/abseil-cpp-20260817.0.tar.gz)
+ set(ABSEIL_TARBALL "${CMAKE_BINARY_DIR}/abseil-cpp-20260817.0.tar.gz")
 -fetch_tarball_with_retry(abseil-cpp "${ABSEIL_URL}" "${ABSEIL_TARBALL}")
  
  FetchContent_Declare(
    abseil_cpp
 -  URL "${ABSEIL_TARBALL}"
 +  DOWNLOAD_COMMAND true
-   PATCH_COMMAND patch -p1 < "${CMAKE_CURRENT_LIST_DIR}/../patches/abseil-20250512.1.patch"
+   PATCH_COMMAND patch -p1 < "${CMAKE_CURRENT_LIST_DIR}/../patches/abseil-20260817.0.patch"
    COMMAND patch -p1 < "${CMAKE_CURRENT_LIST_DIR}/../patches/abseil-gcc-undefined-sanitizer-compilation-fix.patch"
  )
-@@ -302,11 +299,7 @@ if (LEGACY_GLOG)
- 
-   FetchContent_Declare(
-     glog
--    GIT_REPOSITORY https://github.com/romange/glog
--    GIT_TAG Absl
--
--    GIT_PROGRESS    TRUE
--    GIT_SHALLOW     TRUE
-+    DOWNLOAD_COMMAND true
-   )
- 
-   FetchContent_GetProperties(glog)
-@@ -376,7 +369,7 @@ if (WITH_GPERF)
+@@ -373,7 +370,7 @@ if (WITH_GPERF)
  
    add_third_party(
      gperf
@@ -62,53 +49,32 @@ index 050b6b0..471ea05 100644
  
      # GIT_SHALLOW TRUE
      # Remove building the unneeded programs (they fail on macos)
-@@ -406,7 +399,7 @@ endif()
+@@ -403,7 +400,7 @@ endif()
  
  add_third_party(
    xxhash
--  URL https://github.com/Cyan4973/xxHash/archive/v0.8.3.tar.gz
+-  URL https://github.com/Cyan4973/xxHash/archive/v0.8.4.tar.gz
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_CURRENT_BINARY_DIR}/deps-nixpkgs/xxhash/. <SOURCE_DIR>
  
    # A bug in xxhash 0.8.1 that searches for a file that doesn't exist
    PATCH_COMMAND touch <SOURCE_DIR>/xxhsum.1
-@@ -417,7 +410,7 @@ add_third_party(
- 
- add_third_party(
-   uring
--  URL https://github.com/axboe/liburing/archive/refs/tags/liburing-2.13.tar.gz
-+  DOWNLOAD_COMMAND cp -r ${CMAKE_CURRENT_BINARY_DIR}/deps-nixpkgs/uring/. <SOURCE_DIR>
+@@ -418,7 +415,7 @@ add_third_party(
+ if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
+   add_third_party(
+     uring
+-    URL https://github.com/axboe/liburing/archive/refs/tags/liburing-2.15.tar.gz
++    DOWNLOAD_COMMAND cp -r ${CMAKE_CURRENT_BINARY_DIR}/deps-nixpkgs/uring/. <SOURCE_DIR>
  
-   CONFIGURE_COMMAND <SOURCE_DIR>/configure --prefix=${THIRD_PARTY_LIB_DIR}/uring
-   BUILD_COMMAND make -C src
-@@ -426,12 +419,12 @@ add_third_party(
+     CONFIGURE_COMMAND <SOURCE_DIR>/configure --prefix=${THIRD_PARTY_LIB_DIR}/uring
+     BUILD_COMMAND make -C src
+@@ -428,13 +425,12 @@ endif()
  
  add_third_party(
    pugixml
--  URL https://github.com/zeux/pugixml/archive/refs/tags/v1.15.tar.gz
+-  URL https://github.com/zeux/pugixml/archive/refs/tags/v1.16.tar.gz
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_CURRENT_BINARY_DIR}/deps-nixpkgs/pugixml/. <SOURCE_DIR>
  )
  
- if (WITH_AWS)
-   set (AWS_PATCH_COMMAND patch -p1 -d ${THIRD_PARTY_DIR}/aws/ -i ${CMAKE_CURRENT_LIST_DIR}/../patches/aws-sdk-cpp-1.11.717.patch)
--  set(AWS_CMAKE_PASS_FLAGS "-DBUILD_ONLY=s3 -DNO_HTTP_CLIENT=ON -DENABLE_TESTING=OFF  -DENABLE_CURL_LOGGING=OFF -DAUTORUN_UNIT_TESTS=OFF -DBUILD_SHARED_LIBS=OFF -DAWS_SDK_WARNINGS_ARE_ERRORS=OFF -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_POLICY_VERSION_MINIMUM=3.5")
-+  set(AWS_CMAKE_PASS_FLAGS "-DBUILD_ONLY=s3 -DNO_HTTP_CLIENT=ON -DENABLE_TESTING=OFF  -DENABLE_CURL_LOGGING=OFF -DAUTORUN_UNIT_TESTS=OFF -DBUILD_SHARED_LIBS=OFF -DAWS_SDK_WARNINGS_ARE_ERRORS=OFF -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DENFORCE_SUBMODULE_VERSIONS=OFF")
- 
-   if (OPENSSL_CRYPTO_LIBRARY AND OPENSSL_INCLUDE_DIR)
-     string(APPEND AWS_CMAKE_PASS_FLAGS " -Dcrypto_LIBRARY=${OPENSSL_CRYPTO_LIBRARY} -Dcrypto_INCLUDE_DIR=${OPENSSL_INCLUDE_DIR}")
-@@ -449,10 +442,7 @@ if (WITH_AWS)
- 
-   add_third_party(
-     aws
--    GIT_REPOSITORY https://github.com/aws/aws-sdk-cpp.git
--    GIT_TAG 1.11.717
--    GIT_SHALLOW TRUE
--    GIT_CONFIG      submodule.recurse=1 submodule.fetchJobs=10
-+    DOWNLOAD_COMMAND cp -r ${CMAKE_CURRENT_BINARY_DIR}/deps-nixpkgs/aws-sdk-cpp/. <SOURCE_DIR>
-     PATCH_COMMAND "${AWS_PATCH_COMMAND}"
-     CMAKE_PASS_FLAGS "${AWS_CMAKE_PASS_FLAGS}"
-     LIB libaws-cpp-sdk-s3.a libaws-cpp-sdk-core.a libaws-crt-cpp.a libaws-c-mqtt.a libaws-c-event-stream.a libaws-c-s3.a libaws-c-auth.a  libaws-c-http.a libaws-c-io.a libs2n.a libaws-c-compression.a libaws-c-cal.a libaws-c-sdkutils.a libaws-checksums.a libaws-c-common.a
-@@ -461,8 +451,7 @@ endif()
- 
  add_third_party(
    rapidjson
 -  GIT_REPOSITORY https://github.com/Tencent/rapidjson.git
@@ -117,7 +83,7 @@ index 050b6b0..471ea05 100644
    CMAKE_PASS_FLAGS "-DRAPIDJSON_BUILD_TESTS=OFF -DRAPIDJSON_BUILD_EXAMPLES=OFF \
                      -DRAPIDJSON_BUILD_DOC=OFF -DCMAKE_POLICY_VERSION_MINIMUM=3.5"
    LIB "none"
-@@ -470,14 +459,14 @@ add_third_party(
+@@ -442,14 +438,14 @@ add_third_party(
  
  add_third_party(
    cares
@@ -134,7 +100,7 @@ index 050b6b0..471ea05 100644
    SOURCE_SUBDIR "build/cmake"
  
    # for debug pass : "CFLAGS=-fPIC -O0 -ggdb"
-@@ -486,8 +475,7 @@ add_third_party(
+@@ -458,8 +454,7 @@ add_third_party(
  
  add_third_party(
    expected
diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
index c87b287558b8..6906f8e614ac 100644
--- a/pkgs/by-name/dr/dragonflydb/package.nix
+++ b/pkgs/by-name/dr/dragonflydb/package.nix
@@ -1,9 +1,11 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
 
   # Dependencies
+  abseil-cpp_202608,
   c-ares,
   croncpp,
   expected-lite,
@@ -55,31 +57,13 @@
 
 let
   pname = "dragonflydb";
-  version = "2.1.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "dragonflydb";
     repo = "dragonfly";
     tag = "v${version}";
-    hash = "sha256-AOSsOLsLL94Q3Nq3Xce7uXLSsSrVVM51rpcyXU6ZEpU=";
-    fetchSubmodules = true;
-  };
-
-  # dragonfly's helio applies patches written against this exact abseil
-  # release (see helio/patches/abseil-20250512.1.patch), so it's pinned here
-  # rather than taken from nixpkgs' abseil-cpp, which tracks a newer version.
-  abseil-cpp-20250512 = fetchFromGitHub {
-    owner = "abseil";
-    repo = "abseil-cpp";
-    tag = "20250512.1";
-    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
-  };
-
-  aws-sdk-cpp-1-11-717 = fetchFromGitHub {
-    owner = "aws";
-    repo = "aws-sdk-cpp";
-    tag = "1.11.717";
-    hash = "sha256-stDZg9dvKljnbZZUHEn1KmlgDdvW6BK7H7RtGk/nyEI=";
+    hash = "sha256-FbHwvBSzNoHDUGBRy1Yc/LCjASQgbftm7aqnmOTKHlA=";
     fetchSubmodules = true;
   };
 
@@ -90,14 +74,6 @@ let
     hash = "sha256-j6swuGgYGfiFcK3iqd4EKTeU92rZHKTbF5T1fcak/ko=";
   };
 
-  glog-absl = fetchFromGitHub {
-    owner = "romange";
-    repo = "glog";
-    # Head of the Absl branch
-    rev = "a73c809385d17c37030838fe529a9f0713490502";
-    hash = "sha256-68Hx3kIPgyMSdHCUpYr68Cw8V4Umtyd+4VLZc3zUb1s=";
-  };
-
   jsoncons-dragonfly = fetchFromGitHub {
     owner = "dragonflydb";
     repo = "jsoncons";
@@ -117,8 +93,8 @@ let
   lua-dragonfly = fetchFromGitHub {
     owner = "dragonflydb";
     repo = "lua";
-    rev = "Dragonfly-5.4.6a";
-    hash = "sha256-uLNe+hLihu4wMW/wstGnYdPa2bGPC5UiNE+VyNIYY2c=";
+    rev = "Dragonfly-5.4.9";
+    hash = "sha256-ZbTGKJ2hqpZvvS4aR/zl0NnHCfb63cYXCQJA1IuDvy0=";
   };
 
   mimalloc252 = fetchFromGitHub {
@@ -137,16 +113,14 @@ stdenv.mkDerivation {
     ./external-libs.patch
     ./helio-third-party.patch
     # CVE-2026-111279: unbounded allocation from a negative COUNT
-    # https://github.com/dragonflydb/dragonfly/pull/8653
-    ./bound-negative-count.patch
+    (fetchpatch {
+      url = "https://github.com/dragonflydb/dragonfly/commit/e56ec2f5f2446fa814340815b469fada2df6639c.patch";
+      hash = "sha256-tHDunxyiiVvalkidyJsMBbB+SVP3B+PJiBI0G5d4lL8=";
+    })
   ];
 
   postPatch = ''
     chmod +x helio/blaze.sh
-
-    # xxhash 0.8.4 moved cmake_unofficial/ to build/cmake/
-    substituteInPlace helio/cmake/third_party.cmake \
-      --replace-fail "SOURCE_SUBDIR cmake_unofficial" "SOURCE_SUBDIR build/cmake"
   '';
 
   preConfigure = ''
@@ -155,9 +129,8 @@ stdenv.mkDerivation {
 
     # Copy FetchContent dependencies (in helio/cmake/third_party.cmake)
     # These go to build/_deps/ where FetchContent expects them
-    cp -r --no-preserve=mode,ownership ${abseil-cpp-20250512} build/_deps/abseil_cpp-src
+    cp -r --no-preserve=mode,ownership ${abseil-cpp_202608.src} build/_deps/abseil_cpp-src
     cp -r --no-preserve=mode,ownership ${gbenchmark.src} build/_deps/benchmark-src
-    cp -r --no-preserve=mode,ownership ${glog-absl} build/_deps/glog-src
     cp -r --no-preserve=mode,ownership ${gtest.src} build/_deps/gtest-src
 
     # Copy add_third_party dependencies to deps-nixpkgs
@@ -182,15 +155,6 @@ stdenv.mkDerivation {
     mkdir -p build/deps-nixpkgs/cares
     tar -xzf ${c-ares.src} -C build/deps-nixpkgs/cares --strip-components=1
 
-    ${
-      if withAws then
-        ''
-          cp -r --no-preserve=mode,ownership ${aws-sdk-cpp-1-11-717} build/deps-nixpkgs/aws-sdk-cpp
-        ''
-      else
-        ""
-    }
-
     ${
       if withGperf then
         ''
@@ -251,7 +215,7 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "CMAKE_RANLIB" "${gcc-unwrapped}/bin/gcc-ranlib")
     (lib.cmakeBool "ENABLE_GIT_VERSION" false)
     (lib.cmakeBool "WITH_ASAN" withAsan)
-    (lib.cmakeBool "WITH_AWS" withAws)
+    (lib.cmakeBool "WITH_AWS_CLOUD" withAws)
     (lib.cmakeBool "WITH_GCP" withGcp)
     (lib.cmakeBool "WITH_GPERF" withGperf)
     (lib.cmakeBool "WITH_SEARCH" withSearch)
