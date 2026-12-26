From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal_capi: fix installCheckPhase for cross and static builds
Date: Sat, 26 Dec 2026 12:17:02 +0000
Message-ID: <607612.patch.f93fd6e79bc0@nixpkgs.nixlore.dev>
In-Reply-To: <607612@nixpkgs.nixlore.dev>
References: <607612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607612/commits/f93fd6e79bc0dddce7f0a7ad0bea5e261366ad05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installCheckPhase` invoked bare `pkg-config`, `cc`, and `c++` and passed
the combined `--cflags --libs` flags before the source file, which broke
both cross-compilation (where tools are target-prefixed) and static
linking (where `-ltemporal_capi` must follow the source file).

Use `$PKG_CONFIG`, `$CC`, and `$CXX`, split `CFLAGS` and `LIBS` so
`$LIBS` comes after the source file, and guard `doInstallCheck` with
`stdenv.buildPlatform.canExecute stdenv.hostPlatform`.

(cherry picked from commit 1b614e8ff03f23cb3fb4b1bba0460309ddb7d8d7)
---
 pkgs/by-name/te/temporal_capi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/temporal_capi/package.nix b/pkgs/by-name/te/temporal_capi/package.nix
index 9442a6953ac7..fe6edbf39318 100644
--- a/pkgs/by-name/te/temporal_capi/package.nix
+++ b/pkgs/by-name/te/temporal_capi/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # We don't want to run Rust checks, we only check the resulting lib using C/C++ in the installCheckPhase.
   doCheck = false;
-  doInstallCheck = true;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   nativeInstallCheckInputs = [
     stdenv.cc
     pkg-config
@@ -85,10 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    FLAGS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" pkg-config --cflags --libs temporal_capi)
-    cc $FLAGS temporal_capi/tests/c/simple.c -o c_test
+    CFLAGS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" "$PKG_CONFIG" --cflags temporal_capi)
+    LIBS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" "$PKG_CONFIG" --libs temporal_capi)
+    "$CC" $CFLAGS temporal_capi/tests/c/simple.c -o c_test $LIBS
     ./c_test
-    c++ $FLAGS temporal_capi/tests/cpp/simple.cpp -o cpp_test
+    "$CXX" $CFLAGS temporal_capi/tests/cpp/simple.cpp -o cpp_test $LIBS
     ./cpp_test
 
     runHook postInstallCheck
