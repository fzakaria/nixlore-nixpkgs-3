From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-cpp: 2.44.0 -> 3.14.2
Date: Fri, 20 Feb 2026 16:03:32 +0000
Message-ID: <492506.patch.5274c64b4fbe@nixpkgs.nixlore.dev>
In-Reply-To: <492506@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506/commits/5274c64b4fbeb630865d79ea43b471eb49de5e6a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 47 ++++++++------------
 1 file changed, 19 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index a2919dea36d1..40835891e0f1 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
+  abseil-cpp,
   c-ares,
   cmake,
   crc32c,
@@ -13,33 +14,34 @@
   ninja,
   nlohmann_json,
   openssl,
+  opentelemetry-cpp,
   pkg-config,
   protobuf,
   pkgsBuildHost,
-  # default list of APIs: https://github.com/googleapis/google-cloud-cpp/blob/v2.44.0/cmake/GoogleCloudCppFeatures.cmake#L24
+  # default list of APIs: https://github.com/googleapis/google-cloud-cpp/blob/v3.14.2/cmake/GoogleCloudCppFeatures.cmake#L24
   apis ? [ "*" ],
   staticOnly ? stdenv.hostPlatform.isStatic,
 }:
 let
   # defined in cmake/GoogleapisConfig.cmake
-  googleapisRev = "8cd3749f4b98f2eeeef511c16431979aeb3a6502";
+  googleapisRev = "57aa4dbce5d23b2115b2732b10dcb7ddc8e8698d";
   googleapis = fetchFromGitHub {
     name = "googleapis-src";
     owner = "googleapis";
     repo = "googleapis";
     rev = googleapisRev;
-    hash = "sha256-w7jq21qLEiMhuI20C6iUeSskAfZCkZgDCPu5Flr8D48=";
+    hash = "sha256-2owI4P5JOQSB4MAIkdjUbJQ3/eFH02NlNZou0TQXHCA=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-cloud-cpp";
-  version = "2.44.0";
+  version = "3.14.2";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vE3oGGT33cITdAd4e5Xnlx9tX5Sz+wIFQXzj5hdcGDI=";
+    hash = "sha256-qGEEy1jbyW9Ij8yTXY50ekZj+nBmz+hpSWyXsoBi6Cg=";
   };
 
   patches = [
@@ -48,23 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # After 30acc3c, the configPhase fails with:
-  # Target "spanner_database_admin_client_samples" links to:
-  #   google-cloud-cpp::universe_domain
-  # but the target was not found.
-  #
-  # So, we explicitly add `universe_domain` to the list of default features
-  #
-  # Also, we add the missing `<algorithm>` header to fix
-  # "error: 'transform' is not a member of 'std'"
-  postPatch = ''
-    substituteInPlace cmake/GoogleCloudCppFeatures.cmake \
-      --replace-fail \
-        "bigtable;bigquery;iam;logging;pubsub;spanner;storage" \
-        "bigtable;bigquery;iam;logging;pubsub;spanner;storage;universe_domain" \
-
-    sed -e '1i #include <algorithm>' -i google/cloud/testing_util/command_line_parsing.cc
-  '';
+  __structuredAttrs = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
     cmake
@@ -74,14 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     c-ares
+    gbenchmark
+  ];
+
+  propagatedBuildInputs = [
+    abseil-cpp
     crc32c
     (curl.override { inherit openssl; })
     grpc
+    gtest
     nlohmann_json
     openssl
+    opentelemetry-cpp
     protobuf
-    gbenchmark
-    gtest
   ];
 
   doInstallCheck = true;
@@ -145,11 +137,10 @@ stdenv.mkDerivation (finalAttrs: {
     # unconditionally build tests to catch linker errors as early as possible
     # this adds a good chunk of time to the build
     (lib.cmakeBool "BUILD_TESTING" true)
-    (lib.cmakeBool "GOOGLE_CLOUD_CPP_ENABLE_EXAMPLES" false)
 
-    # Explicitly set this variable to true as otherwise `universe_domain` will be filtered out
-    # See https://github.com/googleapis/google-cloud-cpp/pull/15820 for context
-    (lib.cmakeBool "GOOGLE_CLOUD_CPP_ENABLE_UNIVERSE_DOMAIN" true)
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
+
+    (lib.cmakeBool "GOOGLE_CLOUD_CPP_ENABLE_EXAMPLES" false)
   ]
   ++ lib.optionals (apis != [ "*" ]) [
     (lib.cmakeFeature "GOOGLE_CLOUD_CPP_ENABLE" (lib.concatStringsSep ";" apis))
