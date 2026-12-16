From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apache-orc: add cmakeConfigModules/hasCmakeConfigModules
Date: Wed, 16 Dec 2026 19:44:56 +0000
Message-ID: <603380.patch.efc646360f52@nixpkgs.nixlore.dev>
In-Reply-To: <603380@nixpkgs.nixlore.dev>
References: <603380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603380/commits/efc646360f5200694ac16ea120015dd89da70459
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided CMake files have the same issue as in the main build:
paths need to be provided to the required dependencies.
Also, in this case we need full paths because it looks for both
headers and libraries.
---
 pkgs/by-name/ap/apache-orc/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 5c4bc99070e7..8bcbc249f1fe 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -9,6 +9,8 @@
   lz4,
   protobuf,
   snappy,
+  symlinkJoin,
+  testers,
   zlib,
   zstd,
 }:
@@ -87,6 +89,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.ORC_FORMAT_URL = orc-format;
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+    cmakeFlags =
+      let
+        full =
+          pkg:
+          symlinkJoin {
+            inherit (pkg) name;
+            paths = pkg.all;
+          };
+      in
+      [
+        (lib.cmakeFeature "LZ4_HOME" "${full lz4}")
+        (lib.cmakeFeature "PROTOBUF_HOME" "${protobuf'.full}")
+        (lib.cmakeFeature "SNAPPY_HOME" "${full snappy}")
+        (lib.cmakeFeature "ZLIB_HOME" "${full zlib}")
+        (lib.cmakeFeature "ZSTD_HOME" "${full zstd}")
+      ];
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -96,5 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "orc" ];
   };
 })
