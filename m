From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: use meta.{pkg,cmake}ConfigModules, fix new cmake-config test
Date: Fri, 25 Dec 2026 13:44:40 +0000
Message-ID: <607222.patch.5622615e2883@nixpkgs.nixlore.dev>
In-Reply-To: <607222@nixpkgs.nixlore.dev>
References: <607222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607222/commits/5622615e288333c64b788ed2dffc457057fee1be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 600c9a172c00..29eda3a1a8af 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     mecab
     kytea
     libstemmer
-    msgpack-c
   ]
   ++ lib.optionals lz4Support [
     lz4
@@ -63,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
   ];
 
+  propagatedBuildInputs = [
+    msgpack-c
+  ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString zlibSupport "-I${zlib.dev}/include";
 
   strictDeps = true;
@@ -75,7 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (postgresqlPackages) pgroonga;
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "groonga" ];
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      nativeBuildInputs = [ pkg-config ];
     };
   };
 
@@ -93,5 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
       Groonga is an open-source fulltext search engine and column store.
       It lets you write high-performance applications that requires fulltext search.
     '';
+    pkgConfigModules = [ "groonga" ];
+    cmakeConfigModules = [ "Groonga" ];
   };
 })
