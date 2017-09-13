From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ld-wrapper: Use .dylib not .so on Darwin
Date: Wed, 13 Sep 2017 15:43:45 +0000
Message-ID: <29317.patch.88dd9c083338@nixpkgs.nixlore.dev>
In-Reply-To: <29317@nixpkgs.nixlore.dev>
References: <29317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29317/commits/88dd9c083338f65bf8c092fab0ef50423743257f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ld-wrapper in a few places assumes the extension of a dynamic lib. This
makes it accurate on Darwin.
---
 pkgs/build-support/cc-wrapper/default.nix   | 2 ++
 pkgs/build-support/cc-wrapper/ld-wrapper.sh | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0114170b8ebc..4fe9191dd8b3 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -386,6 +386,8 @@ stdenv.mkDerivation {
   # for substitution in utils.sh
   expandResponseParams = "${expand-response-params}/bin/expand-response-params";
 
+  slext = targetPlatform.extensions.sharedLibrary;
+
   crossAttrs = {
     shell = shell.crossDrv + shell.crossDrv.shellPath;
   };
diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
index a775b6da8237..56505582e23c 100644
--- a/pkgs/build-support/cc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
@@ -85,10 +85,10 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ] || [ "$NIX_@infixSalt@_SET_BUILD_I
                 libDirs+=("$p")
                 ;;
             -l)
-                libs["lib${p}.so"]=1
+                libs["lib${p}@slext@"]=1
                 ;;
             -dynamic-linker | -plugin)
-                # Ignore this argument, or it will match *.so and be added to rpath.
+                # Ignore this argument, or it will match *@slext@ and be added to rpath.
                 ;;
             *)
                 case "$p" in
@@ -96,9 +96,9 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ] || [ "$NIX_@infixSalt@_SET_BUILD_I
                         libDirs+=("${p:2}")
                         ;;
                     -l?*)
-                        libs["lib${p:2}.so"]=1
+                        libs["lib${p:2}@slext@"]=1
                         ;;
-                    "${NIX_STORE:-}"/*.so | "${NIX_STORE:-}"/*.so.*)
+                    "${NIX_STORE:-}"/*@slext@ | "${NIX_STORE:-}"/*@slext@.*)
                         # This is a direct reference to a shared library.
                         libDirs+=("${p%/*}")
                         libs["${p##*/}"]=1
