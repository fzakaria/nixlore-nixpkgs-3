From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixFlakes: nlohmann_json with multipleHeaders
Date: Mon, 23 Mar 2020 17:13:17 +0000
Message-ID: <83229.patch.85d182bf962e@nixpkgs.nixlore.dev>
In-Reply-To: <83229@nixpkgs.nixlore.dev>
References: <83229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83229/commits/85d182bf962e5d9b1eb5d3395ab85964b8ba9e36
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc2592b2d6348f73bfc7150f71c3df7cec0bdcd2)
(cherry picked from commit 98ba74107dfb8ab467b6e25f10366eaae688049b)
---
 pkgs/development/libraries/nlohmann_json/default.nix | 8 ++++----
 pkgs/tools/package-management/nix/default.nix        | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
index 43a7cf15c15b..b80423b9974c 100644
--- a/pkgs/development/libraries/nlohmann_json/default.nix
+++ b/pkgs/development/libraries/nlohmann_json/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub, cmake
+, multipleHeaders ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -16,10 +17,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  cmakeFlags = [
-    "-DBuildTests=${if doCheck then "ON" else "OFF"}"
-    "-DJSON_MultipleHeaders=ON"
-  ];
+  cmakeFlags =
+    [ "-DBuildTests=${if doCheck then "ON" else "OFF"}" ]
+    ++ stdenv.lib.optional multipleHeaders "-DJSON_MultipleHeaders=ON";
 
   # A test cause the build to timeout https://github.com/nlohmann/json/issues/1816
   #doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 29af4a90cb90..30d5ce43260f 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -42,7 +42,7 @@ common =
         ++ lib.optionals (!is20) [ curl perl ]
         ++ lib.optionals is24 [ jq ];
 
-      buildInputs = [ curl openssl sqlite xz bzip2 nlohmann_json ]
+      buildInputs = [ curl openssl sqlite xz bzip2 (nlohmann_json.override { multipleHeaders = true; }) ]
         ++ lib.optional (stdenv.isLinux || stdenv.isDarwin) libsodium
         ++ lib.optionals is20 [ brotli boost editline ]
         ++ lib.optionals is24 [ libarchive rustc cargo ]
